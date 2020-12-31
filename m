From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 18:36:24 +0000
Message-ID: <108022.c753023665@nixpkgs.nixlore.dev>
In-Reply-To: <108022@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#issuecomment-753023665
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Ericson2314 do you still have that `sed` expression you used in [531e4b8](https://github.com/NixOS/nixpkgs/commit/531e4b80c97002a542beb8fe356177ebd66cdd8e)?

*digs through fish history*

```fish
begin 
  git ls-files | xargs sed -i -E \
    -e 's%( *buildInputs.*=.*\[.*)autoreconfHook%\1FOO_FOO_FOO%g' \
    -e 's%( *buildInputs.*=.*\[.*)pkgconfig%\1BAR_BAR_BAR%g'
  git ls-files | xargs sed -i -E \
     -e '/FOO_FOO_FOO.*BAR_BAR_BAR/i \  nativeBuildInputs = [ autoreconfHook pkgconfig ];' \
     -e '/BAR_BAR_BAR.*FOO_FOO_FOO/i \  nativeBuildInputs = [ autoreconfHook pkgconfig ];'
  git ls-files | xargs sed -i -E -e 's% *FOO_FOO_FOO(.*) +BAR_BAR_BAR%\1%g' -e 's% *BAR_BAR_BAR(.*) +FOO_FOO_FOO%\1%g'
  git ls-files | xargs sed -i -E \
     -e '/FOO_FOO_FOO/i \  nativeBuildInputs = [ autoreconfHook ];' \
     -e '/BAR_BAR_BAR/i \  nativeBuildInputs = [ pkgconfig ];'
  git ls-files | xargs sed -i -E -e 's% *FOO_FOO_FOO%%g' -e 's% *BAR_BAR_BAR%%g'
end
```
But this is an abomination and someone should use hnix to write something better :).
