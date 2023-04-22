From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrosimple: init at 2.7.0
Date: Sat, 22 Apr 2023 06:28:58 +0000
Message-ID: <223712.c1518531526@nixpkgs.nixlore.dev>
In-Reply-To: <223712@nixpkgs.nixlore.dev>
References: <223712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223712#issuecomment-1518531526
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think next time when you have a suggestion, it would be easier, and
less error-prone, if you directly open a pull-request against my repo.

As a human, I'm likely to introduce unintended errors when applying
suggestions.  Especially when GitHub sends out so poorly formatted
emails.

Yorick ***@***.***> writes:

> @yorickvP requested changes on this pull request.
>
> Thanks! `inotify` can also come from `python3Packages.callPackage`, I checked that that would use the right one :)
>
>> +
> +  propagatedBuildInputs = [
> +    bencode-py
> +    apscheduler
> +    jinja2
> +    python-daemon
> +    importlib-resources
> +    parsimonious
> +    prometheus-client
> +    prompt-toolkit
> +    requests
> +    shtab
> +    python-box
> +    tomli
> +    tomli-w
> +  ] ++ lib.optional withInotify python3Packages.inotify;
>
> ```suggestion
>   ] ++ lib.optional withInotify inotify;
> ```
>
>> +, nix-update-script
> +, pyrosimple
> +, testers
> +, fetchPypi
> +, buildPythonPackage
> +, bencode-py
> +, apscheduler
> +, jinja2
> +, python-daemon
> +, importlib-resources
> +, parsimonious
> +, prometheus-client
> +, prompt-toolkit
> +, requests
> +, shtab
> +, withInotify ? stdenv.isLinux
>
> ```suggestion
> , inotify
> , withInotify ? stdenv.isLinux
> ```
>
>> @@ -0,0 +1,71 @@
> +{ lib
> +, stdenv
> +, python3Packages
>
> ```suggestion
> ```
>
> -- 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/223712#pullrequestreview-1396356152
> You are receiving this because you authored the thread.
>
> Message ID: ***@***.***>
