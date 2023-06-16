From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Fri, 16 Jun 2023 00:14:56 +0000
Message-ID: <222536.c1593874578@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1593874578
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to use RFC42 settings style options (after handling radios and networks of course).

> I'd keep those where you actually want to do that, like you have right now, outside of settings, and do something like
> 
> ```
> settings.isolate_ap = mkDefault cfg.isolateAp;
> ```
> 
> for each (using mkDefault, mkIf, etc. where applicable).

I've only used `mkDefault` for values that have no first-class option from this module (like `logger_syslog` for example), so that users will notice when they override a value that is already explicitly set by the module.
