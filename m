From: "rrix" <rrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] beets: major refactoring
Date: Wed, 25 May 2022 23:53:16 +0000
Message-ID: <172032.c1137987507@nixpkgs.nixlore.dev>
In-Reply-To: <172032@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032#issuecomment-1137987507
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault can you hit me with a cluebat here?
```
{ pkgs, config, ... }:

let
  myBeets = with pkgs; beets.override {
    pluginOverrides = {
      copyartifacts = {
        enable = true;
        propagatedBuildInputs = [ beetsPackages.copyartifacts ];
      };
      alternatives = {
        enable = true;
        propagatedBuildInputs = [ beetsPackages.alternatives ];
      };
    };
  };
in {
  home.packages = [ myBeets ];
}
```
errs:
```
The the list of expected plugins (left side) doesn't match the list of plugins we found (right side):
absubmit							absubmit
acousticbrainz							acousticbrainz
albumtypes							albumtypes
alternatives						      <
aura								aura
badfiles							badfiles
bareasc								bareasc
beatport							beatport
bench								bench
bpd								bpd
bpm								bpm
bpsync								bpsync
bucket								bucket
chroma								chroma
convert								convert
copyartifacts						      <
deezer								deezer
discogs								discogs
duplicates							duplicates
edit								edit
embedart							embedart
embyupdate							embyupdate
export								export
fetchart							fetchart
filefilter							filefilter
fish								fish
freedesktop							freedesktop
fromfilename							fromfilename
ftintitle							ftintitle
fuzzy								fuzzy
gmusic								gmusic
hook								hook
ihate								ihate
importadded							importadded
importfeeds							importfeeds
info								info
inline								inline
ipfs								ipfs
keyfinder							keyfinder
kodiupdate							kodiupdate
lastgenre							lastgenre
lastimport							lastimport
loadext								loadext
lyrics								lyrics
mbcollection							mbcollection
mbsubmit							mbsubmit
mbsync								mbsync
metasync							metasync
missing								missing
mpdstats							mpdstats
mpdupdate							mpdupdate
parentwork							parentwork
permissions							permissions
play								play
playlist							playlist
plexupdate							plexupdate
random								random
replaygain							replaygain
rewrite								rewrite
scrub								scrub
smartplaylist							smartplaylist
sonosupdate							sonosupdate
spotify								spotify
subsonicplaylist						subsonicplaylist
subsonicupdate							subsonicupdate
the								the
thumbnails							thumbnails
types								types
unimported							unimported
web								web
zero								zero
```
