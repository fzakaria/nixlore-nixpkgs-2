From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdm service module: make /run/gdm/.config/monitors.xml configurable
Date: Mon, 01 Dec 2025 03:51:47 +0000
Message-ID: <227963.c3594415275@nixpkgs.nixlore.dev>
In-Reply-To: <227963@nixpkgs.nixlore.dev>
References: <227963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227963#issuecomment-3594415275
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of GNOME 49, this solution no longer works. See [here](https://discourse.ubuntu.com/t/login-screen-zoomed/68173/14) and [here](https://github.com/gdm-settings/gdm-settings/issues/307#issuecomment-3447717016). Here is a NixOS config snippet that works on 25.11 (stable):

```nix
{
  environment.etc."xdg/monitors.xml" = {
    source = "/path/to/.config/monitors.xml";
    mode = "0644";
  };
}
```
