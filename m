From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modprobe options in stage-1
Date: Fri, 04 Feb 2022 13:40:40 +0000
Message-ID: <157839.c1029995229@nixpkgs.nixlore.dev>
In-Reply-To: <157839@nixpkgs.nixlore.dev>
References: <157839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157839#issuecomment-1029995229
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They are in our default kernel configurations, but what about custom kernel configurations?

Admittedly I don't expect anyone to build sound or GPU driver modules in - but this is up to discussion, of course. 

Command line module options have two disadvantages compared to modprobe.d:

* Command line bloat - configuration files seem a better place to store multiple options;
* Options are hard-coded for the running system. For example, if one changes options in modprobe.d and runs `nixos-rebuild switch`, modules will immediately use new options (either new or when reloaded with rmmod/modprobe).

@Mic92 not sure I understand you correctly - you mean compile options into the kernel itself? I don't think most modules expose default configuration values as kernel configuration options.
