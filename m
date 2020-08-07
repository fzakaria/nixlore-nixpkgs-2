From: "notgne2" <notgne2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer: 2020.801.0 -> 2020.806.0
Date: Fri, 07 Aug 2020 10:11:32 +0000
Message-ID: <94833.rc466949694@nixpkgs.nixlore.dev>
In-Reply-To: <94833.rc466860741@nixpkgs.nixlore.dev>
References: <94833@nixpkgs.nixlore.dev> <94833.rc466860741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94833#discussion_r466949694
X-GitHub-Login: notgne2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/bypass-tamper-detection.patch b/pkgs/games/osu-lazer/bypass-tamper-detection.patch
> @@ -0,0 +1,23 @@
> [...]
> +-            }
> +-            catch
> +-            {
> +-                // special case for android builds, which can't read DLLs from a packed apk.
> +-                // should eventually be handled in a better way.
> +-                VersionHash = $"{Version}-{RuntimeInfo.OS}".ComputeMD5Hash();
> +-            }
> ++            VersionHash = "253aa3a3a356a71295bf5b018cd4fda1";

From what I've tested no, it may just be that the versions were "close enough", but I don't think the version gets sent alongside this, the only place it seems to be used is here https://github.com/ppy/osu/blob/80496d8d7f436eb1fee0a87d35c0b5ccde450b7c/osu.Game/Screens/Multi/Play/TimeshiftPlayer.cs#L61
