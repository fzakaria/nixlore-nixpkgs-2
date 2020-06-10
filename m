From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Overriding user-agent used by fetchurl
Date: Wed, 10 Jun 2020 09:19:51 +0000
Message-ID: <90034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90034
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm trying to override User-Agent header used by **fetchurl** (#17757) using:
```
curlOpts = "--user-agent 'Mac OS X'";
```
That leads to:
```
curl: (28) Resolving timed out after 15001 milliseconds
curl: (6) Could not resolve host: X'
curl: (22) The requested URL returned error: 404 Not Found
```
That's caused by whitespaces in the 'Mac OS X' string, otherwise it works correctly (e.g. with 'Mac_OS_X').

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90034
