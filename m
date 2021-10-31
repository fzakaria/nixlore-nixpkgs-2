From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profiles/all-hardware.nix: add reset-raspberry for USB on RPi 4
Date: Sun, 31 Oct 2021 20:44:07 +0000
Message-ID: <143885.c955788501@nixpkgs.nixlore.dev>
In-Reply-To: <143885@nixpkgs.nixlore.dev>
References: <143885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143885#issuecomment-955788501
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've also tested building the LTS kernel variant of the image. It builds, as `modules-closure.sh` handles built-in vs. module. However, you would be right that it'll break if using older kernel (the option seems to be added in 5.10). Is it a supported usecase of `all-hardware.nix` profile?

Hard to say if it's a *supported* use-case. We don't have a public interface with support, so a lot of external uses end up using internal interfaces.

The issue here is we also don't have the correct semantics to ask for kernel modules in a strict or lenient manner.

I guess as long as the main use-cases work (building the published iso images and the sd images) it's fine?
