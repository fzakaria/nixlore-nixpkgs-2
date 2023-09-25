From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: improve build phases output
Date: Mon, 25 Sep 2023 10:13:27 +0000
Message-ID: <257229.rc1335681845@nixpkgs.nixlore.dev>
In-Reply-To: <257229.patch.288756e6017c@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev> <257229.patch.288756e6017c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229#discussion_r1335681845
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1508,17 +1508,7 @@ distPhase() {
> [...]
> -        buildPhase) echo "building";;
> -        checkPhase) echo "running tests";;
> -        installPhase) echo "installing";;
> -        fixupPhase) echo "post-installation fixup";;
> -        installCheckPhase) echo "running install tests";;
> -        *) echo "$phase";;
> -    esac
> +        echo "started $phase"

 1. I think you should explicitly print the word "phase". I am not sure which lines are printed before/after, but just "started X" might be less informative than "started phase X". Also I have tried many times to just search for "phase" in output to see what happens in which phase. By printing the word "phase", iterating through matches for "phase" would enable that.
 
```suggestion
        echo "started phase: $phase"
```

 2. I am not sure whether "started"/"finished" is the canonical terminology regarding phases. If it is, then okay, I won't complain. But I personally feel that "finished" should be used sparingly, and I also think that "begin"/"end" or "start"/"end" would be better.
 
```suggestion
        echo "begin phase: $phase"
```
```suggestion
        echo "beginning of phase: $phase"
```
```suggestion
        echo "start phase: $phase"
```
```suggestion
        echo "start of phase: $phase"
```
