From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: fix CVE-2023-28446
Date: Wed, 05 Apr 2023 12:17:28 +0000
Message-ID: <224804.c1497392141@nixpkgs.nixlore.dev>
In-Reply-To: <224804@nixpkgs.nixlore.dev>
References: <224804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224804#issuecomment-1497392141
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cve details:

```
// Expected Prompt
┌ ⚠️  Deno requests run access to "cat"
├ Requested by `Deno.Command().output()` API
├ Run again with --allow-run to bypass this prompt.
└ Allow? [y/n/A] (y = yes, allow; n = no, deny; A = allow all run permissions) >

// Actual Prompt
┌ ⚠️  Deno requests run access to "echo"
├ Requested by `Deno.Command().output()` API
├ Run again with --allow-run to bypass this prompt.
└ Allow? [y/n/A] (y = yes, allow; n = no, deny; A = allow all run permissions) >
```

---

this build's output:

```
λ ./result/bin/deno run --unstable cve-2023-28446-poc.ts
┌ ⚠️  Deno requests run access to "cat".
├ Requested by `┌ ⚠️  Deno requests run access to "echo"├ Requested by `Deno.Command().output()` API
├ Run again with --allow-run to bypass this prompt.
└ Allow? [y/n/A] (y = yes, allow; n = no, deny; A = allow all run permissions) >
```

Correctly lists `cat` for the first line. The `Requested by` section does still show the cheeky string that's trying to modify that first line which could cause some confusion but still good IMO. Will be an improvement from the current build & tide us over until #221462
