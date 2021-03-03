From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-occ: replace sudo with su
Date: Wed, 03 Mar 2021 14:09:20 +0000
Message-ID: <114966.c789740227@nixpkgs.nixlore.dev>
In-Reply-To: <114966@nixpkgs.nixlore.dev>
References: <114966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114966#issuecomment-789740227
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading the expression again I finally realised what this is for:
`occ` is added to `environment.systemPackages` and this is mean for being able to run `occ` from the shell while running it as the correct user.

Hard-coding `sudo` as the privilege dropping method isn't very friendly and whether this is even going to work or not highly depends on your `sudo` setup.
`sudo` isn't even the only privilege escalation/dropping method, there is also `doas` for example and this module implicitly depends on `sudo` being present which isn't always the case.

The current `sudo`-based approach _will_ implicitly require root access for a majority of setups while changing the privilege dropping would make that explicit and require a user to call `sudo occ`.

I think changing this to `su` makes more sense as it makes less assumptions about the surrounding system, but it should have a changelog entry.
