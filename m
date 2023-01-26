From: "monkey2000" <monkey2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio-module-xrdp package request
Date: Thu, 26 Jan 2023 08:58:32 +0000
Message-ID: <147730.c1404711198@nixpkgs.nixlore.dev>
In-Reply-To: <147730@nixpkgs.nixlore.dev>
References: <147730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147730#issuecomment-1404711198
X-GitHub-Login: monkey2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently made a successful attempt to integrate pulseaudio-module-xrdp to NixOS. For someone who may want to do this, I recommend a few links:

1. An open but stale PR working on xrdp and pulseaudio-module-xrdp package: https://github.com/NixOS/nixpkgs/pull/83928
2. If you load the module but it doesn't make sound, refer: https://github.com/neutrinolabs/pulseaudio-module-xrdp/issues/44#issuecomment-933412948 and https://github.com/neutrinolabs/pulseaudio-module-xrdp/pull/59.   
  This is because your pulseaudio server is running under systemd and it lacks a few xrdp-related environment variables. You can inject these variables by creating a wrapper from the last link.
