From: "CorbanR" <CorbanR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: init at 2.9.1
Date: Wed, 16 Feb 2022 23:56:01 +0000
Message-ID: <149751.rc808553414@nixpkgs.nixlore.dev>
In-Reply-To: <149751.rc795236051@nixpkgs.nixlore.dev>
References: <149751@nixpkgs.nixlore.dev> <149751.rc795236051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149751#discussion_r808553414
X-GitHub-Login: CorbanR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpulsar/default.nix b/pkgs/development/libraries/libpulsar/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +      #include <pulsar/Client.h>
> +      int main (int argc, char **argv) {
> +        pulsar::Client client("pulsar://localhost:6650");
> +        return 0;
> +      }
> +    ''} > test.cc
> +        ${if stdenv.isDarwin
> +        then "$CC++ test.cc -L $out/lib -I $out/include -lpulsar -o test"

Yes. Thank you for all your comments, I have made multiple updates, removing some cruft!
