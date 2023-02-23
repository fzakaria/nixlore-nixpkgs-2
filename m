From: "puppe" <puppe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/paperless: download NLTK data
Date: Thu, 23 Feb 2023 14:52:23 +0000
Message-ID: <215750.c1441924890@nixpkgs.nixlore.dev>
In-Reply-To: <215750@nixpkgs.nixlore.dev>
References: <215750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215750#issuecomment-1441924890
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Description:  
> Use `defaultServiceConfig` for systemd hardening, which uses `TemporaryFileSystem` instead of `ProtectSystem` to restrict filesystem access.

Thanks! I have incorporated your changes. I would have preferred to do it that way anyway to be consistent with the other services. But to be honest, I wasn‘t able to figure out which paths to include in `BindReadOnlyPaths` to make it work. So, I fell back to do it the way I usually harden services (doing what `systemd-analyze security` tells me).

> > but even with the '+' prefix, some restrictions were still applied to the download script.
> > Those restrictions prevented the script from downloading any data. This might be a bug in systemd
> 
> This is expected behavior. The '+' prefix just sets the process user to `root`, but all namespace related settings are unchanged. It's possible to run the downloader in `preStart` by switching to the root network namespace, like so:

You‘re right. I had another look at `man systemd.service`. Quote (emphasis mine):

> If the executable path is prefixed with "+" then the process is executed with full privileges. In this mode privilege restrictions configured with User=, Group=, CapabilityBoundingSet= or the various *file system* namespacing options (such as PrivateDevices=, PrivateTmp=) are not applied to the invoked command line […].

The `+` prefix does not affect *network* namespacing so it‘s not a bug in systemd (but still counterintuitive IMO).

In case anyone is wondering. Yes I force-pushed three times in the last few minutes. At first, I had rebased the pull request onto the current master branch which was a bad idea. It made comparing the old version to the new version ususable because of all the changes in the master branch. So, I force-pushed the old version again. And then I force-pushed the new version with your changes (but without rebasing onto the current master branch).
