From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: UI controls in the "preferences" pages are broken
Date: Thu, 10 Aug 2023 14:24:46 +0000
Message-ID: <248357.c1673324529@nixpkgs.nixlore.dev>
In-Reply-To: <248357@nixpkgs.nixlore.dev>
References: <248357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248357#issuecomment-1673324529
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a feeling this might be a qt6 or pyqt6 issue since I believe that UX is a pyqt rendered thing.

Switching it over to pyqt5 makes those checkboxes work on my machine, and the core functionality (studying) still works. The core functionality is all rust + javascript at this point I think, with basically no QT, so it makes sense this wouldn't impact it.

I think the pragmatic thing is to package this with pyqt5 for now, and then once upstream stops supporting pyqt5, we can see if this bug is fixed, and if not properly understand it then.
