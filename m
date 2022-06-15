From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Localtime service is failing
Date: Wed, 15 Jun 2022 19:51:19 +0000
Message-ID: <177792.c1156862048@nixpkgs.nixlore.dev>
In-Reply-To: <177792@nixpkgs.nixlore.dev>
References: <177792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177792#issuecomment-1156862048
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting from there:

> ## Configuring GeoClue
> 
> Unfortunately, GeoClue is stubbornly a Gnome and desktop-centric service. There's no way (literally)
> to use it from a system service without manual intervention, unless you can convince them to add
> your app to a whitelist. You can:
> 
> 1. Configure a geoclue agent (e.g., the demo agent), and configure the demo agent to allow
>    `localtimed`. I've tried having localtime autostart this if it can't find an agent running, but
>    GeoClue insisted that there was no agent running anyways.
> 2. Disable geoclue agents by clearing the agent whitelist in `/etc/geoclue/geoclue.conf`. This is by
>    far the simplest approach, but it will allow arbitrary apps to get your location.

I think it should be possible to do (1) by adding a geoclue agent service for the `localtime` user.
