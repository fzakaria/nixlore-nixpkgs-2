From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pulsar-client-cpp
Date: Tue, 07 Dec 2021 19:31:50 +0000
Message-ID: <146913.rc764302254@nixpkgs.nixlore.dev>
In-Reply-To: <146913.rc759585769@nixpkgs.nixlore.dev>
References: <146913@nixpkgs.nixlore.dev> <146913.rc759585769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146913#discussion_r764302254
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pulsar-client-cpp/default.nix b/pkgs/development/libraries/pulsar-client-cpp/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +      int main (int argc, char **argv) {
> +        pulsar::Client client("pulsar://localhost:6650");
> +        return 0;
> +      }
> +    ''} > test.cc
> +        ${if stdenv.isDarwin
> +        then "$CC++ test.cc -L $out/lib -I $out/include -lpulsar -o test"
> +        else "g++ test.cc -L $out/lib -I $out/include -lpulsar -o test" }

If I don't, it looks for `gcc++`, which is not found
