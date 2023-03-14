From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-emoji: promises inexistent black-and-white version
Date: Tue, 14 Mar 2023 18:03:43 +0000
Message-ID: <221181.c1468583263@nixpkgs.nixlore.dev>
In-Reply-To: <221181@nixpkgs.nixlore.dev>
References: <221181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221181#issuecomment-1468583263
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Google makes it available as two separate font families here:
https://fonts.google.com/noto/specimen/Noto+Emoji
https://fonts.google.com/noto/specimen/Noto+Color+Emoji

So, two separate downloads:
https://fonts.google.com/download?family=Noto%20Emoji
https://fonts.google.com/download?family=Noto%20Color%20Emoji

Unfortunately, the google upstream github repository didn't make the .ttf available on github so nixpkgs didn't pick it up. In fact, even Fedora - which fetches and builds the normal color version from source - didn't build the font and instead just downloaded the pre-built zip and added it into their source package manually:
```
Source4:        Noto_Emoji.zip
```
...
```
# Pre-built, and included with the source:
--
  | install -m 0644 -p fonts/NotoColorEmoji.ttf %{buildroot}%{_fontdir}
```
( https://src.fedoraproject.org/rpms/google-noto-emoji-fonts/blob/rawhide/f/google-noto-emoji-fonts.spec )

The separate hashes listed here: https://src.fedoraproject.org/rpms/google-noto-emoji-fonts/blob/rawhide/f/sources

And their rpms for both source and outputs can be downloaded here: https://koji.fedoraproject.org/koji/buildinfo?buildID=2118241

Their copy of .zip is here: https://src.fedoraproject.org/lookaside/extras/google-noto-emoji-fonts/Noto_Emoji.zip
