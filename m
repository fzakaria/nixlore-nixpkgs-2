From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Sat, 13 Jan 2024 20:54:20 +0000
Message-ID: <248972.r1820093046@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#pullrequestreview-1820093046
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Suggestions should fix `libappindicator` finding at runtime.

![Bildschirmfoto_2024-01-13_21-51-47](https://github.com/NixOS/nixpkgs/assets/23431373/f4b3ae57-271a-4671-a5d9-d7ef6ee3e091)

  Explanation, if desired
The library is in `buildInputs`, but that only matters for linking. `libappindicator` is not being linked, instead it gets looked up via `dlopen` at runtime.

The options for handling this are:

- Find the code that calls the equivalent of `dlopen("libname.so")` and `substituteInPlace` it to `dlopen("${lib.getLib libname}/lib/libname.so")`. But I have no clue how you'd patch that in vendored Rust dependencies
- Use `env.NIX_LDFLAGS = "-lname"` to force build-time linkage against the library, which will make `dlopen()` re-use that link if it has the same name. But this can be abit finnicky, and it's kind of an ugly solution IMO.
- Wrap the resulting binary to add the paths of required libraries to `LD_LIBRARY_PATH` at runtime before launching the real executable. That's what I've chosen here.

---

I'm not really a fan of the `ui-build` being copy-pasted in `coolercontrol-gui` and `coolercontrold`. I think it should be moved into a separate package like the other parts (smth like `coolercontrol-ui-data` maybe), and pulled in as an input into those parts that need it (`coolercontrol` at the top, then `coolercontrol.coolercontrol-ui-data` where needed).

Do you think you could do that, or any differing opinions on that?

(Thanks for all the effort you guys are pouring into this software btw, and your persistence with this PR :green_heart:)
