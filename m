From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokodon: init at 22.11.2
Date: Fri, 04 Nov 2022 07:17:59 +0000
Message-ID: <170466.c1303059799@nixpkgs.nixlore.dev>
In-Reply-To: <170466@nixpkgs.nixlore.dev>
References: <170466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170466#issuecomment-1303059799
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i got this further along (maybe all the way?). try adding `kitemmodels` and `pimcommon` to `buildInputs`.

----

without these, `nix log '.#tokodon'` showed this during the `cmake` invocation:

```
-- The following RUNTIME packages have not been found:
 
 * org.kde.kitemmodels-QMLModule, QML module 'org.kde.kitemmodels' is a runtime dependency.
 ```
 
these new buildInputs don't actually make that warning go away, but the application _does_ start now and shows me a login page. actually, grepping for `kitem` in the Tokodon source doesn't give any results except for a single reference to it in CMakeLists.txt. i tried removing that reference and it still builds/runs -- but only if i keep `kitemmodels` and `pimcommon` in the `buildInputs`.
 
so i'm not sure what the deal with that dep is. maybe some input into this package should have specified them as `propagatedBuildInputs`. i'll toy around with the app later & see if it's in a good state with this.
