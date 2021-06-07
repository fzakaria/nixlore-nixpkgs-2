From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/02 normalise test driver nix expressions
Date: Mon, 07 Jun 2021 06:30:37 +0000
Message-ID: <125973.rc646304302@nixpkgs.nixlore.dev>
In-Reply-To: <125973.patch.3884ff70badc@nixpkgs.nixlore.dev>
References: <125973@nixpkgs.nixlore.dev> <125973.patch.3884ff70badc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125973#discussion_r646304302
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -973,7 +973,7 @@ def subtest(name: str) -> Iterator[None]:
>  
>  
>  if __name__ == "__main__":
> -    arg_parser = argparse.ArgumentParser()
> +    arg_parser = argparse.ArgumentParser(prog="@name@")

i stumble on this one: it appears evitable to do raw text-sustitution-preprocessing on the test script. if we open this box, then questions arise why we don't substitute/insert a lot of other things, too.

or am i seeing this wrong and this has nothing to do with substitution? i stumble on the surrounding `@`s
