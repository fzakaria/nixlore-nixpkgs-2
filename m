From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: Can't find PDF files in "Open"
Date: Wed, 08 Feb 2023 13:50:08 +0000
Message-ID: <209706.c1422629403@nixpkgs.nixlore.dev>
In-Reply-To: <209706@nixpkgs.nixlore.dev>
References: <209706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209706#issuecomment-1422629403
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the cause: Wine's file associations were somehow interfering (according to logs, Okular was seeing `x-wine-extension-pdf` instead of `application/pdf`). I solved it by following https://appuals.com/unregister-wine-file-associations-linux/.
Should I report this to bugs.kde.org, or somewhere else? (Or is it already reported?)
