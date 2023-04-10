From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-driver: init at 1.30.1
Date: Mon, 10 Apr 2023 11:00:00 +0000
Message-ID: <223382.c1501679122@nixpkgs.nixlore.dev>
In-Reply-To: <223382@nixpkgs.nixlore.dev>
References: <223382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223382#issuecomment-1501679122
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yrd Unfortunately building says not much here because of the behavior of the original derivation.
The upstream playwright structure is highly complex: On a FHS linux system, playwright will download (at least) a patched chromium, a patched firefox and a custom webkit browser - all as binaries.
The original derivation masks that by forcefully replacing these binaries with unpatched ones from nixpkgs.
This results in the browsers being unusable by playwright as the necessary features are missing.
Luckily chromium from nixpkgs works for simple tests, but of course the patches from playwright are also missing there, some advanced usage might also break.
