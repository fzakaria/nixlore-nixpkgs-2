From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: run tests in passthru
Date: Thu, 30 Jun 2022 18:36:59 +0000
Message-ID: <178869.rc911341401@nixpkgs.nixlore.dev>
In-Reply-To: <178869.rc910452838@nixpkgs.nixlore.dev>
References: <178869@nixpkgs.nixlore.dev> <178869.rc910452838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178869#discussion_r911341401
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -177,16 +182,23 @@ stdenv.mkDerivation rec {
> [...]
> +      ocaml-curly = useThisCurl ocamlPackages.curly;
> +      pycurl = useThisCurl python3.pkgs.pycurl;
> +      php-curl = useThisCurl phpExtensions.curl;
> +      # error: attribute 'override' missing
>        # Additional checking with support http3 protocol.
> -      inherit (nixosTests) nginx-http3;
> +      # nginx-http3 = useThisCurl nixosTests.nginx-http3;
> +      nginx-http3 = nixosTests.nginx-http3;

It fails on 2 machines that I tried on and it fails on ofborg


```
client #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
client #                                  Dload  Upload   Total   Spent    Left  Speed
client #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0*   Trying 192.168.2.101:443...
client # * Connect socket 5 over QUIC to 192.168.2.101:443
server # [    5.526163] dhcpcd[679]: eth0: soliciting an IPv6 router
client # * ngtcp2: recvfrom() unexpectedly returned -1
client # * connect to 192.168.2.101 port 443 failed: Failure when receiving data from the peer
client # * Failed to connect to acme.test port 443 after 174 ms: Failure when receiving data from the peer
client #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
client # * Closing connection 0
client # curl: (56) ngtcp2: recvfrom() unexpectedly returned -1
```
