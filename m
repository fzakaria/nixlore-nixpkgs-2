From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phosh-mobile-settings: init at 0.21.1
Date: Sat, 01 Oct 2022 13:18:13 +0000
Message-ID: <193845.c1264363962@nixpkgs.nixlore.dev>
In-Reply-To: <193845@nixpkgs.nixlore.dev>
References: <193845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193845#issuecomment-1264363962
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds for me but fails with
> 
> ```
> (phosh-mobile-settings:54302): GLib-GIO-ERROR **: 13:42:33.026: Settings schema 'org.sigxcpu.feedbackd' is not installed
> Trace/breakpoint trap (core dumped)
> ```

thanks for testing. what’s your environment? i set `programs.feedbackd.enable = mkForce false` and confirmed there was no mention of feedbackd in `/run/current-system` but could not reproduce it under phosh. i may try running this under a different DE tomorrow to see if/how it blows up.

~~i saw somewhere in the nixpkgs docs to include `gsettings-desktop-schemas` in buildInputs. i couldn’t identify any difference with v.s. without it, but perhaps it needs to be added.~~

**edit**: confirmed the schema error on sway/wayland. `gsettings-desktop-schemas` doesn't fix it.
