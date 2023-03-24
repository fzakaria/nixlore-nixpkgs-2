From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox: segmentation fault (core dumped)
Date: Fri, 24 Mar 2023 21:54:06 +0000
Message-ID: <221346.c1483467124@nixpkgs.nixlore.dev>
In-Reply-To: <221346@nixpkgs.nixlore.dev>
References: <221346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221346#issuecomment-1483467124
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also affected by this issue. I noticed some VMs could start and others couldn't. I compared the settings and found the culprit: Audio tab, "Host Audio Driver", if "Default", or "ALSA Audio", will crash. "PulseAudio" works fine. "OSS Audio" and "Null Audio" give not sound. 

So there is some issue with ALSA Audio, which sadly is the default, at least for Linux guest VMs.
