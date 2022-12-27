From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade lensfun to 0.3.3
Date: Tue, 27 Dec 2022 16:34:43 +0000
Message-ID: <207531.c1366032000@nixpkgs.nixlore.dev>
In-Reply-To: <207531@nixpkgs.nixlore.dev>
References: <207531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207531#issuecomment-1366032000
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You nee the right version of the XML files (which lensfun calls the "database") so simply fetching the XML files for master won't work. Master has v2 profiles, while 0.3.3 requires v1 profiles. 

We can either run the python conversion script as is done in the [flatpak version of dt](https://github.com/flathub/org.darktable.Darktable/blob/master/org.darktable.Darktable.json#L68), or I'm going to create a repo that contains just the results of the python script and a script to update them. My overlay of lensfun is impure and just grabs the unversioned tarball of lens profile XML files from Bronger's site, but I understand that won't be accepted in nixpkgs.
