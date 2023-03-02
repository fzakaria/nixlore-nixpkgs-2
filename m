From: "dagargo" <dagargo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microdude: init at 2.3
Date: Thu, 02 Mar 2023 13:58:07 +0000
Message-ID: <219003.c1451906319@nixpkgs.nixlore.dev>
In-Reply-To: <219003@nixpkgs.nixlore.dev>
References: <219003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219003#issuecomment-1451906319
X-GitHub-Login: dagargo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MicroDude includes a Python 3 module, which is installed via `setuptools`, and a few desktop related resources such as the desktop file, the application icon or the translations. As I didn't find a way to distribute these resources with `setuptools`, I decided to install them via `Makefile` and to reduce the amount of installation steps I decided to include a call to `python3 setup.py install` in the `install` target.

Here is the file for reference.

https://github.com/dagargo/microdude/blob/cc58e8e53919e6852131e1ea7a885a339e7dfb83/Makefile

But I discourage the packaging of MicroDude. I still need to add a warning to the project against its future usage. The reason is that [Elektroid](https://github.com/dagargo/elektroid) covers all the MicroDude functionality and much more. Elektroid is purely managed with `autotools` so packaging it would be easier.

Elektroid is already on Debian and includes installation instructions for other distributions.

Sadly, there is not an official Elektroid release including the compatibility with MicroBrute yet. But the master branch includes all the code and should work for everyone.

If you're interested, I can make the 2.5 release during the following days. (Some translations are missing.)
