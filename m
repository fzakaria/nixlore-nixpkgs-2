From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phosh: 0.14.1 -> 0.15.0, phoc: 0.11.0 -> 0.12.0
Date: Wed, 09 Feb 2022 22:36:51 +0000
Message-ID: <157124.c1034269423@nixpkgs.nixlore.dev>
In-Reply-To: <157124@nixpkgs.nixlore.dev>
References: <157124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157124#issuecomment-1034269423
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar

> Possibly problematic changes:
> 
>     * [run: Drop gnome session setup.](https://gitlab.gnome.org/World/Phosh/phosh/-/commit/b466034a5eed79be981e6fd6924d8f9db83bab50) Most of the time people want phosh+phoc so the session just causes trouble. We can drop it and people can needing a session can just fire it up.
> 
>     * [run: Always start unlocked.](https://gitlab.gnome.org/World/Phosh/phosh/-/commit/be3ce5c529067aa50ec2dbda9c9b78f1cc6abb3b) Running nested is the main use case and one usually wants an unlocked shell there so run unlocked by default. If people want to run locked they can pass '-L'.

I believe both of those changes only have to do with the development launcher. The launcher script we use is [`data/phosh.in`](https://gitlab.gnome.org/World/Phosh/phosh/-/blob/016036f67aa2a0b6b375495b8ab21369dbd77288/data/phosh.in#L51) which starts both phoc and phosh with a regular gnome-session. For the record, with this update phosh does start locked with other gnome-session components launched correctly.
