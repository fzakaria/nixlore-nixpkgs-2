From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow disabling of TPM related kernel modules in stage 1 systemd.
Date: Tue, 27 Jun 2023 20:18:19 +0000
Message-ID: <239532.c1610157535@nixpkgs.nixlore.dev>
In-Reply-To: <239532@nixpkgs.nixlore.dev>
References: <239532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239532#issuecomment-1610157535
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Frankly, I have no idea what we should do about this. @lilyinstarlight was the last person I discussed it with, so I'd be interested to hear her opinion on the matter.

Yeah, to be honest I'm still not completely sure on the best way forward

Judging by your testing, it looks like we'll get the most value from stripping cryptsetup/fido/tpm-related stuff from `pkgs.systemdStage1` by default (maybe rename too?) and only choosing between `pkgs.systemd` and `pkgs.systemdStage1` depending on whether cryptsetup is needed, and then separately adding the tpm2 or fido files as necessary

That might add another option or two, but will give the best space-saving to maintainability ratio from what I can tell based on your results
