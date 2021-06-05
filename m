From: "jmercouris" <jmercouris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nyxt: fix on darwin
Date: Sat, 05 Jun 2021 20:22:23 +0000
Message-ID: <125113.c855290991@nixpkgs.nixlore.dev>
In-Reply-To: <125113@nixpkgs.nixlore.dev>
References: <125113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125113#issuecomment-855290991
X-GitHub-Login: jmercouris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The work around was due to modifiers being incorrectly handled on macOS. I could not reliably query GTK for the active modifiers. Instead, I had to capture them at keypress time and manually toggle them on/off.

With regards to Quartz being a problem, I was able to run directly in Quartz without using XQuartz (though I did notice some strange problems). If you can, I strongly suggest attempting to use the GK-GTK renderer instead of just the GTK version as provided in this PR. It may fix many of your issues.
