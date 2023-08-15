From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Tue, 15 Aug 2023 12:42:44 +0000
Message-ID: <245394.c1678869671@nixpkgs.nixlore.dev>
In-Reply-To: <245394@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#issuecomment-1678869671
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, here I am with a status update.

First, let's begin with the easy stuff.

The issue with the shared secrets had already been found in https://github.com/NixOS/nixpkgs/issues/177423, and https://github.com/NixOS/nixpkgs/issues/177423#issuecomment-1153245975 suggests to address it by relying on the `LoadCredential=` Systemd directive, which I think is a great idea.

Moving on.

Setting up `build` is a two-level configuration process, where we must both configure the service and define the VM images running the builds. The image configuration looks like is the only fundamentally different part from other Sourcehut services.
The current module accepts an attribute set of derivations producing VM disk images under the `services.sourcehut.build.images` attribute. Configuring a machine image from scratch is tiresome, as can be seen from https://github.com/NixOS/nixpkgs/pull/133984#issue-970889139, so a nice [NixOS image definition](https://git.sr.ht/~sircmpwn/builds.sr.ht/tree/34a2271713df9740ff59e27c933eb68997b2899e/item/images/nixos/image.nix) that can be evaluated at build time is already [supported by upstream](https://man.sr.ht/builds.sr.ht/compatibility.md#nixos). It is very easy to use, as it is sufficient to evaluate:
```
(import ("${pkgs.sourcehut.buildsrht}/lib/images/nixos/image.nix") {
            pkgs =  <optional-pkgs-override>;
          })
```
in order to produce the necessary derivation.
Unfortunately, this evaluation fails under my Flake configuration, but not for the reason stated in https://github.com/NixOS/nixpkgs/issues/126111#issuecomment-858579414. Apparently, it is now possible to evaluate store paths in a pure environment, but the problem is that there is no way to provide a `system` input attribute to `nixos/lib/eval-config.nix`, making it default to `builtins.currentSystem` , which is unavailable inside pure builds. This issue ought to be resolved upstream, and I'll try to contact the NixOS image maintainer (@fgaz) to see if we can have an optional `system` attribute passed through the `image.nix` function.
For now, I am building a NixOS image with the following derivation, sourced directly from the [upstream source](https://git.sr.ht/~sircmpwn/builds.sr.ht/tree/34a2271713df9740ff59e27c933eb68997b2899e/item/images/nixos):
```
          let
            baseSystemConfiguration = { pkgs, ... }:
              {
                # passwordless ssh server
                services.openssh = {
                  enable = true;
                  permitRootLogin = "yes";
                  extraConfig = "PermitEmptyPasswords yes";
                };
                
                users = {
                  mutableUsers = false;
                  # build user
                  extraUsers."build" = {
                    isNormalUser = true;
                    uid = 1000;
                    extraGroups = [ "wheel" ];
                    password = "";
                  };
                  users.root.password = "";
                };
                security.sudo.wheelNeedsPassword = false;
                nix.trustedUsers = [ "root" "build" ];
                
                # builds.sr.ht-image-specific network settings
                networking = {
                  hostName = "build";
                  dhcpcd.enable = false;
                  defaultGateway.address = "10.0.2.2";
                  usePredictableInterfaceNames = false; # so that we just get eth0 and not some weird id
                  interfaces."eth0".ipv4.addresses = [{
                    address = "10.0.2.15";
                    prefixLength = 25;
                  }];
                  enableIPv6 = false;
                  nameservers = [
                    # OpenNIC anycast
                    "134.195.4.2" # https://servers.opennicproject.org/edit.php?srv=ns4.any.dns.opennic.glue
                    # Google as a fallback :(
                    "8.8.8.8"
                  ];
                  firewall.allowedTCPPorts = [ 22 ]; # allow ssh
                };
                
                environment.systemPackages = with pkgs; [
                  gitMinimal
                  mercurial
                  curl
                  gnupg
                ];
              };
            qemuSystemConfiguration = { pkgs, ... }:
              {
                imports = [ baseSystemConfiguration ];
                fileSystems."/".device = "/dev/disk/by-label/nixos";
                boot.initrd.availableKernelModules = [
                  "xhci_pci"
                  "ehci_pci"
                  "ahci"
                  "usbhid"
                  "usb_storage"
                  "sd_mod"
                  "virtio_balloon"
                  "virtio_blk"
                  "virtio_pci"
                  "virtio_ring"
                ];
                boot.loader = {
                  grub = {
                    version = 2;
                    device = "/dev/vda";
                  };
                  timeout = 0;
                };
              };
            makeDiskImage = import "${pkgs.path}/nixos/lib/make-disk-image.nix";
            evalConfig = import "${pkgs.path}/nixos/lib/eval-config.nix";
            config = (evalConfig {
              modules = [ qemuSystemConfiguration ];
              system = "x86_64-linux";
            }).config;
          in
            makeDiskImage {
              inherit pkgs config;
              lib = pkgs.lib;
              diskSize = 16000;
              format = "qcow2-compressed";
              contents = [{
                source = pkgs.writeText "gitconfig" ''
                [user]
                name = builds.sr.ht
                email = builds@sr.ht
                '';
                target = "/home/build/.gitconfig";
                user = "build";
                group = "users";
                mode = "644";
              }];
            };
```
Finally, for the difficult part, I tried to run the service.

The web UI works correctly, and I submitted the following manifest to test everything out:
```
image: nixos/unstable
tasks:
  - say-hello: |
      echo hello
  - say-world: |
      echo world
```
This run produced an error 500 response, the job is stuck in the `pending` state, logs cannot be retrieved from the web UI (`Error fetching logs for task "None"`), and the following is spat out on the system log:
```
buildsrht-api: 2023/08/14 21:50:39 invalid redis URL scheme: redis+socket
buildsrht-api: 2023/08/14 21:50:39 invalid redis URL scheme: redis+socket
buildsrht-api: 2023/08/14 21:50:39 goroutine 38 [running]:
buildsrht-api: git.sr.ht/~sircmpwn/core-go/server.EmailRecover({0xef2a50, 0xc0002a5d40}, {0xccaa40, 0xc0001fd750})
buildsrht-api:         git.sr.ht/~sircmpwn/core-go@v0.0.0-20230411141100-89b1b48997a8/server/email.go:48 +0x1a7
buildsrht-api: github.com/99designs/gqlgen/graphql.(*OperationContext).Recover(0xc0002e04c8?, {0xef2a50, 0xc0002a5d40}, {0xccaa40?, 0xc0001fd750?})
buildsrht-api:         github.com/99designs/gqlgen@v0.17.29/graphql/context_operation.go:124 +0x3e
buildsrht-api: git.sr.ht/~sircmpwn/builds.sr.ht/api/graph/api.(*executionContext)._Mutation_submit.func1()
buildsrht-api:         git.sr.ht/~sircmpwn/builds.sr.ht/api/graph/api/generated.go:4385 +0x6a
buildsrht-api: panic({0xccaa40, 0xc0001fd750})
buildsrht-api:         runtime/panic.go:884 +0x213
buildsrht-api: git.sr.ht/~sircmpwn/builds.sr.ht/api/graph.(*mutationResolver).Submit(0xa?, {0xef2a50, 0xc0002a5d40}, {0xc0000422a0, 0x65}, {0x155d3b8, 0x0, 0x0}, 0xc0001fd040, 0x0, ...)
buildsrht-api:         git.sr.ht/~sircmpwn/builds.sr.ht/api/graph/schema.resolvers.go:346 +0x3b3
buildsrht-api: git.sr.ht/~sircmpwn/builds.sr.ht/api/graph/api.(*executionContext)._Mutation_submit.func2.1({0xef2a50?, 0xc0002a5d40})
buildsrht-api:         git.sr.ht/~sircmpwn/builds.sr.ht/api/graph/api/generated.go:4392 +0x2a4
buildsrht-api: git.sr.ht/~sircmpwn/core-go/server.Access({0xef2a50, 0xc0002a5d40}, {0xc09ab3?, 0xef2a50?}, 0xc000081b20, {0xdce1c2, 0x4}, {0xdcd9f4, 0x2})
buildsrht-api:         git.sr.ht/~sircmpwn/core-go@v0.0.0-20230411141100-89b1b48997a8/server/directives.go:55 +0x21d
buildsrht-api: main.main.func1({0xef2a50?, 0xc0002a5d40?}, {0x0?, 0x0?}, 0xee8080?, {0xdce1c2?, 0xc000081b20?}, {0xdcd9f4?, 0xc0000e2860?})
buildsrht-api:         git.sr.ht/~sircmpwn/builds.sr.ht/api/server.go:34 +0x3d
buildsrht-api: git.sr.ht/~sircmpwn/builds.sr.ht/api/graph/api.(*executionContext)._Mutation_submit.func2.2({0xef2a50, 0xc0002a5d40})
buildsrht-api:         git.sr.ht/~sircmpwn/builds.sr.ht/api/graph/api/generated.go:4406 +0xd7
buildsrht-api: git.sr.ht/~sircmpwn/builds.sr.ht/api/graph/api.(*executionContext)._Mutation_submit.func2({0xef2a50, 0xc0002a5d40})
buildsrht-api:         git.sr.ht/~sircmpwn/builds.sr.ht/api/graph/api/generated.go:4409 +0xe4
buildsrht-api: github.com/99designs/gqlgen/graphql/executor.processExtensions.func4({0xef2a50?, 0xc0002a5d40?}, 0xc0001ede30?)
buildsrht-api:         github.com/99designs/gqlgen@v0.17.29/graphql/executor/extensions.go:72 +0x26
buildsrht-api: git.sr.ht/~sircmpwn/builds.sr.ht/api/graph/api.(*executionContext)._Mutation_submit(0xc0001fcf60, {0xef2a50, 0xc0002a5bc0}, {0xc0000d9d80?, {0xc0001fcfc0?, 0x0?, 0xc0000e2a18?}})
buildsrht-api:         git.sr.ht/~sircmpwn/builds.sr.ht/api/graph/api/generated.go:4389 +0x219
buildsrht-api: git.sr.ht/~sircmpwn/builds.sr.ht/api/graph/api.(*executionContext)._Mutation.func1({0xef2a50?, 0xc0002a5bc0?})
buildsrht-api:         git.sr.ht/~sircmpwn/builds.sr.ht/api/graph/api/generated.go:12064 +0x45
buildsrht-api: github.com/99designs/gqlgen/graphql/executor.processExtensions.func3({0xef2a50?, 0xc0002a5bc0?}, 0xc9f940?)
buildsrht-api:         github.com/99designs/gqlgen@v0.17.29/graphql/executor/extensions.go:69 +0x26
buildsrht-api: git.sr.ht/~sircmpwn/builds.sr.ht/api/graph/api.(*executionContext)._Mutation(0xc0001fcf60, {0xef2a50, 0xc0002a5b30}, {0xc0001fccc0, 0x1, 0x1})
buildsrht-api:         git.sr.ht/~sircmpwn/builds.sr.ht/api/graph/api/generated.go:12063 +0x724
buildsrht-api: git.sr.ht/~sircmpwn/builds.sr.ht/api/graph/api.(*executableSchema).Exec.func2({0xef2a50?, 0xc0002a5b00?})
buildsrht-api:         git.sr.ht/~sircmpwn/builds.sr.ht/api/graph/api/generated.go:1363 +0x93
buildsrht-api: github.com/99designs/gqlgen/graphql/executor.(*Executor).DispatchOperation.func1.1.1({0xef2a50, 0xc0002a5b00})
buildsrht-api:         github.com/99designs/gqlgen@v0.17.29/graphql/executor/executor.go:119 +0x2b
buildsrht-api: github.com/99designs/gqlgen/graphql/executor.processExtensions.func2({0xef2a50?, 0xc0002a5b00?}, 0xc9f940?)
buildsrht-api:         github.com/99designs/gqlgen@v0.17.29/graphql/executor/extensions.go:66 +0x26
buildsrht-api: github.com/99designs/gqlgen/graphql/executor.(*Executor).DispatchOperation.func1.1({0xef2a50, 0xc0002a5a40})
buildsrht-api:         github.com/99designs/gqlgen@v0.17.29/graphql/executor/executor.go:118 +0x113
buildsrht-api: github.com/99designs/gqlgen/graphql/handler/transport.POST.Do({0xef2a50?}, {0x7fc7a917f380?, 0xc000083a40}, 0xc0000f9e00, {0xef1a70, 0xc0001e54a0})
buildsrht-api:         github.com/99designs/gqlgen@v0.17.29/graphql/handler/transport/http_post.go:91 +0x504
buildsrht-api: github.com/99designs/gqlgen/graphql/handler.(*Server).ServeHTTP(0xc000080fc0, {0x7fc7a917f380, 0xc000083a40}, 0xc0000f9e00)
buildsrht-api:         github.com/99designs/gqlgen@v0.17.29/graphql/handler/server.go:121 +0x273
buildsrht-api: net/http.HandlerFunc.ServeHTTP(0xcdc900?, {0x7fc7a917f380?, 0xc000083a40?}, 0xc00003e845?)
buildsrht-api:         net/http/server.go:2122 +0x2f
buildsrht-api: github.com/go-chi/chi.(*Mux).routeHTTP(0xc0000845a0, {0x7fc7a917f380, 0xc000083a40}, 0xc0000f9d00)
buildsrht-api:         github.com/go-chi/chi@v4.1.2+incompatible/mux.go:431 +0x1f9
buildsrht-api: net/http.HandlerFunc.ServeHTTP(0xef2a50?, {0x7fc7a917f380?, 0xc000083a40?}, 0x14fa8e0?)
buildsrht-api:         net/http/server.go:2122 +0x2f
buildsrht-api: git.sr.ht/~sircmpwn/core-go/webhooks.Middleware.func1.1({0x7fc7a917f380, 0xc000083a40}, 0xc0000f9c00)
buildsrht-api:         git.sr.ht/~sircmpwn/core-go@v0.0.0-20230411141100-89b1b48997a8/webhooks/middleware.go:15 +0x144
buildsrht-api: net/http.HandlerFunc.ServeHTTP(0xef2a50?, {0x7fc7a917f380?, 0xc000083a40?}, 0x14fa6e0?)
buildsrht-api:         net/http/server.go:2122 +0x2f
buildsrht-api: git.sr.ht/~sircmpwn/builds.sr.ht/api/account.Middleware.func1.1({0x7fc7a917f380, 0xc000083a40}, 0xc0000f9b00)
buildsrht-api:         git.sr.ht/~sircmpwn/builds.sr.ht/api/account/middleware.go:24 +0x144
buildsrht-api: net/http.HandlerFunc.ServeHTTP(0xef2a50?, {0x7fc7a917f380?, 0xc000083a40?}, 0x14fa840?)
buildsrht-api:         net/http/server.go:2122 +0x2f
buildsrht-api: git.sr.ht/~sircmpwn/builds.sr.ht/api/loaders.Middleware.func1({0x7fc7a917f380, 0xc000083a40}, 0xc0000f9a00)
buildsrht-api:         git.sr.ht/~sircmpwn/builds.sr.ht/api/loaders/middleware.go:243 +0x34d
buildsrht-api: net/http.HandlerFunc.ServeHTTP(0xef2a50?, {0x7fc7a917f380?, 0xc000083a40?}, 0x14fa8c0?)
buildsrht-api:         net/http/server.go:2122 +0x2f
buildsrht-api: git.sr.ht/~sircmpwn/core-go/server.(*Server).WithDefaultMiddleware.func2.1({0x7fc7a917f380, 0xc000083a40}, 0xc0000f9900)
buildsrht-api:         git.sr.ht/~sircmpwn/core-go@v0.0.0-20230411141100-89b1b48997a8/server/server.go:211 +0x21a
buildsrht-api: net/http.HandlerFunc.ServeHTTP(0xef2a50?, {0x7fc7a917f380?, 0xc000083a40?}, 0xd05a00?)
buildsrht-api:         net/http/server.go:2122 +0x2f
buildsrht-api: github.com/go-chi/chi/middleware.Timeout.func1.1({0x7fc7a917f380, 0xc000083a40}, 0xc0000f9800)
buildsrht-api:         github.com/go-chi/chi@v4.1.2+incompatible/middleware/timeout.go:45 +0x1cd
buildsrht-api: net/http.HandlerFunc.ServeHTTP(0xc0000f9700?, {0x7fc7a917f380?, 0xc000083a40?}, 0xc000039960?)
buildsrht-api:         net/http/server.go:2122 +0x2f
buildsrht-api: github.com/go-chi/chi/middleware.RequestLogger.func1.1({0xef2280, 0xc0000fa1c0}, 0xc0000f9700)
buildsrht-api:         github.com/go-chi/chi@v4.1.2+incompatible/middleware/logger.go:46 +0x17d
buildsrht-api: net/http.HandlerFunc.ServeHTTP(0xc0000f9700?, {0xef2280?, 0xc0000fa1c0?}, 0xc000100000?)
buildsrht-api:         net/http/server.go:2122 +0x2f
buildsrht-api: github.com/go-chi/chi/middleware.RealIP.func1({0xef2280, 0xc0000fa1c0}, 0xc0000f9700)
buildsrht-api:         github.com/go-chi/chi@v4.1.2+incompatible/middleware/realip.go:34 +0x9e
buildsrht-api: net/http.HandlerFunc.ServeHTTP(0xef2a50?, {0xef2280?, 0xc0000fa1c0?}, 0x14fa850?)
buildsrht-api:         net/http/server.go:2122 +0x2f
buildsrht-api: git.sr.ht/~sircmpwn/core-go/auth.internalAuth({0xc0001fc170, 0x2, 0x0?}, {0xc0002b00f0, 0xe4, 0xf0}, {0xef2280, 0xc0000fa1c0}, 0xc0000f9400, {0xeee280, ...})
buildsrht-api:         git.sr.ht/~sircmpwn/core-go@v0.0.0-20230411141100-89b1b48997a8/auth/middleware.go:286 +0x573
buildsrht-api: git.sr.ht/~sircmpwn/core-go/auth.Middleware.func1.1({0xef2280, 0xc0000fa1c0}, 0xc0000f9400)
buildsrht-api:         git.sr.ht/~sircmpwn/core-go@v0.0.0-20230411141100-89b1b48997a8/auth/middleware.go:717 +0x4f3
buildsrht-api: net/http.HandlerFunc.ServeHTTP(0xef2a50?, {0xef2280?, 0xc0000fa1c0?}, 0x14fa8a0?)
buildsrht-api:         net/http/server.go:2122 +0x2f
buildsrht-api: git.sr.ht/~sircmpwn/core-go/redis.Middleware.func1.1({0xef2280, 0xc0000fa1c0}, 0xc0000f9300)
buildsrht-api:         git.sr.ht/~sircmpwn/core-go@v0.0.0-20230411141100-89b1b48997a8/redis/middleware.go:21 +0x145
buildsrht-api: net/http.HandlerFunc.ServeHTTP(0xef2a50?, {0xef2280?, 0xc0000fa1c0?}, 0x14fa880?)
buildsrht-api:         net/http/server.go:2122 +0x2f
buildsrht-api: git.sr.ht/~sircmpwn/core-go/database.Middleware.func1.1({0xef2280, 0xc0000fa1c0}, 0xc0000f9200)
buildsrht-api:         git.sr.ht/~sircmpwn/core-go@v0.0.0-20230411141100-89b1b48997a8/database/middleware.go:21 +0x145
buildsrht-api: net/http.HandlerFunc.ServeHTTP(0xef2a50?, {0xef2280?, 0xc0000fa1c0?}, 0x14fa890?)
buildsrht-api:         net/http/server.go:2122 +0x2f
buildsrht-api: git.sr.ht/~sircmpwn/core-go/email.Middleware.func1.1({0xef2280, 0xc0000fa1c0}, 0xc0000f9100)
buildsrht-api:         git.sr.ht/~sircmpwn/core-go@v0.0.0-20230411141100-89b1b48997a8/email/worker.go:240 +0x145
buildsrht-api: net/http.HandlerFunc.ServeHTTP(0xef2a50?, {0xef2280?, 0xc0000fa1c0?}, 0xdd8d19?)
buildsrht-api:         net/http/server.go:2122 +0x2f
buildsrht-api: git.sr.ht/~sircmpwn/core-go/config.Middleware.func1.1({0xef2280, 0xc0000fa1c0}, 0xc0000f9000)
buildsrht-api:         git.sr.ht/~sircmpwn/core-go@v0.0.0-20230411141100-89b1b48997a8/config/middleware.go:23 +0x144
buildsrht-api: net/http.HandlerFunc.ServeHTTP(0x40f8aa?, {0xef2280?, 0xc0000fa1c0?}, 0xf8?)
buildsrht-api:         net/http/server.go:2122 +0x2f
buildsrht-api: git.sr.ht/~sircmpwn/core-go/server.(*Server).WithDefaultMiddleware.func1.1({0xef2280, 0xc0000fa1c0}, 0x14faa01?)
buildsrht-api:         git.sr.ht/~sircmpwn/core-go@v0.0.0-20230411141100-89b1b48997a8/server/server.go:183 +0x6c
buildsrht-api: net/http.HandlerFunc.ServeHTTP(0xef29a8?, {0xef2280?, 0xc0000fa1c0?}, 0x14faa10?)
buildsrht-api:         net/http/server.go:2122 +0x2f
buildsrht-api: github.com/go-chi/chi.(*Mux).ServeHTTP(0xc0000845a0, {0xef2280, 0xc0000fa1c0}, 0xc0000f8d00)
buildsrht-api:         github.com/go-chi/chi@v4.1.2+incompatible/mux.go:86 +0x296
buildsrht-api: net/http.serverHandler.ServeHTTP({0xef0060?}, {0xef2280, 0xc0000fa1c0}, 0xc0000f8d00)
buildsrht-api:         net/http/server.go:2936 +0x316
buildsrht-api: net/http.(*conn).serve(0xc0001f0480, {0xef2a50, 0xc0002a4330})
buildsrht-api:         net/http/server.go:1995 +0x612
buildsrht-api: created by net/http.(*Server).Serve
buildsrht-api:         net/http/server.go:3089 +0x5ed
buildsrht-api: 2023/08/14 21:50:39 "POST http://localhost:5102/query HTTP/1.1" from xx.xx.xx.xxx - 200 78B in 11.880368ms
gunicorn: [2023-08-14 21:50:39,045] ERROR in app: Exception on /submit [POST]
gunicorn: Traceback (most recent call last):
gunicorn:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/flask/app.py", line 2529, in wsgi_app
gunicorn:     response = self.full_dispatch_request()
gunicorn:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/flask/app.py", line 1825, in full_dispatch_request
gunicorn:     rv = self.handle_user_exception(e)
gunicorn:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/flask/app.py", line 1823, in full_dispatch_request
gunicorn:     rv = self.dispatch_request()
gunicorn:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/flask/app.py", line 1799, in dispatch_request
gunicorn:     return self.ensure_sync(self.view_functions[rule.endpoint])(**view_args)
gunicorn:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/srht/oauth/__init__.py", line 43, in wrapper
gunicorn:     return f(*args, **kwargs)
gunicorn:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/buildsrht/blueprints/jobs.py", line 271, in submit_POST
gunicorn:     job_id = submit_build(current_user, _manifest, note=note,
gunicorn:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/buildsrht/runner.py", line 26, in submit_build
gunicorn:     resp = exec_gql("builds.sr.ht", """
gunicorn:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/srht/graphql/client.py", line 20, in exec_gql
gunicorn:     return op.execute(site, user=user, client_id=client_id, valid=valid)
gunicorn:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/srht/graphql/client.py", line 100, in execute
gunicorn:     raise GraphQLError(resp)
gunicorn: srht.graphql.client.GraphQLError: {'errors': [{'message': 'internal system error', 'path': ['submit']}], 'data': None}
```
This error is utterly incomprehensible to me, so I hope it is something that can be easily solved on the GraphQL side, but I have no idea what GraphQL is apart from the obvious meaning of its name. Maybe is just a misconfiguration on my part.

Anyway, this concludes the status report. I can see that there are some small issues that can be tackled straightforwardly, so maybe it is wiser to chip at Sourcehut little by little, opening some spun-off PRs and then rebasing this larger update onto them? But I don't know how the rest of the updates come into play in all of this. In any case, I am more than willing to help by spinning off a `services` deprecation PR, a credentials PR and, if necessary, a patch for the `image.nix` expression, in case the maintainer is unresponsive. Just give me the word and I'll be on it.
