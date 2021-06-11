From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiotractive: init at 0.5.1
Date: Fri, 11 Jun 2021 08:32:08 +0000
Message-ID: <126328.c859387629@nixpkgs.nixlore.dev>
In-Reply-To: <126328@nixpkgs.nixlore.dev>
References: <126328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126328#issuecomment-859387629
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The approach with installing dependencies "as-needed" or "on-the-fly" during runtime will not work for most distributions if the packages are handled by the distribution's package management systems. From the operating system's point of view of Home Assistant there are no "optional" requirements. If it's a dependency then that dependency has to be present if one wants to run the integration.

Using the distribution packages of Home Assistant allows one to run it in an isolated environment. You don't have to have an uplink during run-time as all dependencies are present (those which are available as packages). Distribution packages are providing a similar experience like running Home Assistant Core but with the advantage of having Python modules system-wide available and not dealing with `venv`s.
