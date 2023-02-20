From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect timezone reported in logseq
Date: Mon, 20 Feb 2023 15:43:21 +0000
Message-ID: <217320.c1437218704@nixpkgs.nixlore.dev>
In-Reply-To: <217320@nixpkgs.nixlore.dev>
References: <217320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217320#issuecomment-1437218704
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiosity, when you run `date` in your console, is it correct?

FYI both versions before the PR a are using an app image. Before, the contents were extracted and stored in /nix/store, now appimage-run stores them in ~/.cache/... The difference might be that before the system's electron was being run , whereas now the electron that was extracted from the app image is being used.
I'm curious if there's an extra wrapper that appimage-run generates that isn't setting the timezone correctly, but that would be an appimage-run problem. Maybe somebody who's more intimate with the script might know.

The only test I can think of is to run `date` from within the same environment as the one logseq is being run.
