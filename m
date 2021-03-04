From: "ozanvos" <ozanvos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: fix build on Darwin
Date: Thu, 04 Mar 2021 14:31:10 +0000
Message-ID: <115083.c790659061@nixpkgs.nixlore.dev>
In-Reply-To: <115083@nixpkgs.nixlore.dev>
References: <115083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115083#issuecomment-790659061
X-GitHub-Login: ozanvos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this fix however, the resulting Docker image does not seem to run:
```
$ docker run -t hello-docker:pr20f6xnq5s7vra7gg0xzjhm2x849haq
standard_init_linux.go:219: exec user process caused: exec format error
```

Although [the tutorial](https://nixos.org/guides/building-and-running-docker-images.html) hints at macOS support with "However, you can also use the native Docker installation of your OS, if you are on another Linux distribution or MacOS", it seems like the `hello` executable in the Docker image ends up being built for Darwin.
```
$ docker image inspect hello-docker:pr20f6xnq5s7vra7gg0xzjhm2x849haq
    ...
            "Cmd": [
                "/nix/store/70pxcwpdiq7ddrk4w8axfl51s9xh9ahn-hello-2.10/bin/hello"
    ...
```

```
$ file /nix/store/70pxcwpdiq7ddrk4w8axfl51s9xh9ahn-hello-2.10/bin/hello
/nix/store/70pxcwpdiq7ddrk4w8axfl51s9xh9ahn-hello-2.10/bin/hello: Mach-O 64-bit executable x86_64

$ /nix/store/70pxcwpdiq7ddrk4w8axfl51s9xh9ahn-hello-2.10/bin/hello
Hello, world!
```

This leaves me wondering whether `pkgs.dockerTools.buildImage` is supposed to run on Darwin in the first place.
