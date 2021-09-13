From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: LinuxGSM
Date: Mon, 13 Sep 2021 20:07:12 +0000
Message-ID: <137459.c918534733@nixpkgs.nixlore.dev>
In-Reply-To: <137459@nixpkgs.nixlore.dev>
References: <137459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137459#issuecomment-918534733
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this needs packaging here.
Usage instructions say one should simply download the latest linuxgsm-script, then run it from the CLI.
Aside from that, it is very likely that the script will not work on NixOS: Its sole purpose is to download and install Game-Servers in an imperative manner, which conflicts with the declarative approach of Nix. (It would make more sense if LinuxGSM was able to generate Nix-snippet to include in a system configuration.)
Just compare:
For LinuxGSM you first to get the dependencies right (manually), then download the installer, then install the server. Then manually take care about updating the server, fixing issues when dependencies break etc.
https://linuxgsm.com/lgsm/mcserver/
The real fun starts, when you have two servers with conflicting requirements (e.g. two different OpenSSL versions).
In NixOS, you just set a few config options and issue one command to rebuild your system:
https://search.nixos.org/options?channel=21.05&from=0&size=50&sort=relevance&type=packages&query=minecraft-server

So, thanks for taking the time to open this request, but users of LinuxGSM should stick to one of the officially supported Linux Distros (Ubuntu, Debian, CentOS).
That said, you can still use the powers of NixOS to declaratively create a container/VM with one of the mentioned Distros and run LinuxGSM there.

If you were rather interested in running one particular server, please open a new issue!
