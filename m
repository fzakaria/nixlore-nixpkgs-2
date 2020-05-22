From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many systemd units are not-found after fresh install
Date: Fri, 22 May 2020 17:16:55 +0000
Message-ID: <88597.c632814060@nixpkgs.nixlore.dev>
In-Reply-To: <88597@nixpkgs.nixlore.dev>
References: <88597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88597#issuecomment-632814060
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datafoo most of these are probably caused by `After=` (or `Wants=`) referring to unit files not installed.
Having `After=` referring to a non-existent unit file is probably fine, just a bit ugly.

Can you grep which unit files refer the mentioned unites, and add this info to the list?

That should make things a bit easier to dive into.
