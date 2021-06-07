From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/02 normalise test driver nix expressions
Date: Mon, 07 Jun 2021 06:49:06 +0000
Message-ID: <125973.rc646312904@nixpkgs.nixlore.dev>
In-Reply-To: <125973.rc646304302@nixpkgs.nixlore.dev>
References: <125973@nixpkgs.nixlore.dev> <125973.rc646304302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125973#discussion_r646312904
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

ok it's too early in the day for me, it is about substitution of course.

but i don't understand why we need to mix such things again. initially, you wanted to refactor the driver a bit to prepare for the upcoming tmux changes. now i am reviewing all kinds of different things that i wasn't expecting and this with all the coupled discussions drags too much time. i won't be able to timely accompany such efforts if we keep mixing things up.
