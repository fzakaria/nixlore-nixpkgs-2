From: "4JX" <4JX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gtk4-desktop-icons-ng-ding: add patches to make it work
Date: Thu, 25 May 2023 12:22:38 +0000
Message-ID: <233903.c1562813740@nixpkgs.nixlore.dev>
In-Reply-To: <233903@nixpkgs.nixlore.dev>
References: <233903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233903#issuecomment-1562813740
X-GitHub-Login: 4JX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does this extension handle the cases where both nautilus and nemo (or none) are installed? Because I think it is doing run-time lookups and trying things?

As far as I understand it for the none case it expects you to at least have `nautilus` https://gitlab.com/smedius/desktop-icons-ng/-/blob/main/app/desktopManager.js#L128

As for when both are present it's controlled by a preference
![Screenshot from 2023-05-25 14-20-56](https://github.com/NixOS/nixpkgs/assets/79868816/839fd79b-b324-4a0c-8493-6946fa212bfe)

I do believe that leaving it to runtime is the better option for those two.

Edit: Updated the patch to reflect that
