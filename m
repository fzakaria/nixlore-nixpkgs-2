From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-free: init at 8.1.0.221006
Date: Mon, 13 Feb 2023 07:52:30 +0000
Message-ID: <201544.c1427491542@nixpkgs.nixlore.dev>
In-Reply-To: <201544@nixpkgs.nixlore.dev>
References: <201544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201544#issuecomment-1427491542
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't just mirror it for licensing reasons

https://hex-rays.com/licenses/EULA_IDA_FREE.pdf

> Restrictions
>
> **You may not distribute** copies of the software to another party or transfer the software from one computer to another if one computer belongs to another party.
>
> **You may not modify**, adapt, translate, rent, lease, resell, sub-license, distribute, or create derivative works based upon the software or any part thereof.

hmm. we can still create an `ida-free-installer` which will download ida-free on runtime

web archive fail
lets use the web archive for [ida-free](https://hex-rays.com/ida-free/)

[idafree82_linux.run](https://web.archive.org/web/*/https://out7.hex-rays.com/files/idafree82_linux.run)
[idafree82_mac.app.zip](https://web.archive.org/web/*/https://out7.hex-rays.com/files/idafree82_mac.app.zip)
[arm_idafree82_mac.app.zip](https://web.archive.org/web/*/https://out7.hex-rays.com/files/arm_idafree82_mac.app.zip)
[idafree82_windows.exe](https://web.archive.org/web/*/https://out7.hex-rays.com/files/idafree82_windows.exe)

edit: web archive fails to save the new version

> Save Page Now browser crashed on URL https://out7.hex-rays.com/files/idafree82_linux.run

probably because the server does not send a content-type (only for the linux file, all other files work)
```
curl -s -I https://out7.hex-rays.com/files/idafree82_linux.run | grep -v -e ^ETag -e ^Date

HTTP/1.1 200 OK
Server: Apache
Last-Modified: Tue, 24 Jan 2023 14:55:10 GMT
Accept-Ranges: bytes
Content-Length: 86388748
```
