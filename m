From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-posh: 12.22.0 -> 12.25.0
Date: Sun, 04 Dec 2022 12:19:57 +0000
Message-ID: <204466.rc1038961094@nixpkgs.nixlore.dev>
In-Reply-To: <204466.rc1038957941@nixpkgs.nixlore.dev>
References: <204466@nixpkgs.nixlore.dev> <204466.rc1038957941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204466#discussion_r1038961094
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/oh-my-posh/default.nix b/pkgs/development/tools/oh-my-posh/default.nix
> @@ -1,25 +1,39 @@
> [...]
> +  version = "12.25.0";
>  
>    src = fetchFromGitHub {
>      owner = "jandedobbeleer";
>      repo = pname;
> -    rev = "v${version}";
> -    hash = "sha256-UIoMJjZrU9aDGnDx5K2SJO6lBgivMqGUDbtTfF3WfNE=";
> +    rev = "refs/tags/v${version}";

I am not fundamentally opposed to this change, but it seems to only be done for >10% of `fetchFromGitHub` uses, and applied inconsistently, as it was not called out during the initial review of this package. can we get something added to the official documentation, or at least a change drafted to ensure a sense of consensus for this new style?

EDIT: also, unlike the linked thread, I have rarely seen this, thus fall on the side of "fix it if it breaks"
