From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/02 normalise test driver nix expressions
Date: Mon, 07 Jun 2021 14:07:36 +0000
Message-ID: <125973.rc646621828@nixpkgs.nixlore.dev>
In-Reply-To: <125973.rc646304302@nixpkgs.nixlore.dev>
References: <125973@nixpkgs.nixlore.dev> <125973.rc646304302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125973#discussion_r646621828
X-GitHub-Login: blaggacao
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

No worries! :wink: I guess we should be able to mobilize backup. I'm doing small steps to make it easier to review, obviously at the expense of the big picture.

This substitution, as the comment in `testing-python.nix` suggests is because 
`exec -a` doesn't seem to have effect for python shebang scripts.

So if you run the script and get the help text, then it would show as `.nixos-test-driver-wrapper` which does not correspond to what you did and hence is confusing ("a lie").

I'd be happy if somebody could patch python so we can fall back to the well established `exec -a`.
