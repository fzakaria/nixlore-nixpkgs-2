From: "ajrouvoet" <ajrouvoet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infer: Static Analysis suite by Facebook
Date: Sat, 07 May 2022 10:00:26 +0000
Message-ID: <148048.c1120179237@nixpkgs.nixlore.dev>
In-Reply-To: <148048@nixpkgs.nixlore.dev>
References: <148048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148048#issuecomment-1120179237
X-GitHub-Login: ajrouvoet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so letting infer guess at paths is a bad idea under NixOS. I figured I'd try running it with a compilation database instead. That works well:

```
clang -MJ compilation_commands.json lhd.c

# That generates a json file with the relevant flags.
# Strangely enough it is ill formatted when generated for a single file.
# You have to edit it to be a valid json array containing a single object, no trailing comma.

# now we can invoke infer
infer run --compilation-database compilation_commands.json
```

Not quite a from-source derivation yet. But the patchelf'ed binary is a quick path to something that at least basically looks like its working now.
