From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird: 102.13.0 -> 115.0
Date: Wed, 12 Jul 2023 12:50:24 +0000
Message-ID: <242970.c1632472503@nixpkgs.nixlore.dev>
In-Reply-To: <242970@nixpkgs.nixlore.dev>
References: <242970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242970#issuecomment-1632472503
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm getting close to the bottom of the rabbit hole, the following snippet
```js
let db = Cc["@mozilla.org/calendar/timezone-database;1"].getService(Ci.calITimezoneDatabase)
db.getTimezoneDefinition("Asia/Shanghai")
```
evaluates to
```
"BEGIN:VTIMEZONE
TZID:Asia/Shanghai
X-TZINFO:Asia/Shanghai[2023c]
<redacted>
```
in the official binaries, but to
```
"BEGIN:VTIMEZONE
TZID:Asia/Shanghai
Asia/Shanghai[2023c]
BEGIN:STANDARD
<redacted>
```
in our build, and the result seem to get parsed by an [ical parser](https://github.com/darktrojan/ical.js), which bails out on the offending line.
