From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutter: 0.99 -> 0.99.2
Date: Fri, 29 Oct 2021 15:29:27 +0000
Message-ID: <143444.c954835387@nixpkgs.nixlore.dev>
In-Reply-To: <143444@nixpkgs.nixlore.dev>
References: <143444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143444#issuecomment-954835387
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean... this does not launch on *NixOS*... (or does this works for you?)

From this:

```
Gtk3::ImageView version 10 required--this is only version 9 at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 74.
	Shutter::App::BEGIN() called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 74
	eval {...} called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 74
BEGIN failed--compilation aborted at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 74.
```

And this change: https://github.com/shutter-project/shutter/commit/0977bc2772e169e4929b2aa2916bd645dd0b5390

I guess perlPackages.Gtk3ImageView in Nixpkgs needs to upgrade to 10 (we currently have 9) to make this work.
