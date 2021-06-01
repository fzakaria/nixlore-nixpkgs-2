From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ruby: jit support
Date: Tue, 01 Jun 2021 17:20:36 +0000
Message-ID: <125260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125260
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this PR: https://github.com/NixOS/nixpkgs/pull/119506 JIT support was disabled by default for ruby. This was done on the basis of the closure size, which grows significantly due to the inclusion of LLVM.

There are some questions here:

- Do we prioritize closure size or features?
- Is there a middle ground that ensures we have binary substitution for both camps?

I understand that some people want to keep closure size down, while others want all the features.

In the case of @dasJ, it seems like gitlab performance has decreased to an unacceptable level, so for them it's very desirable to have JIT support enabled.

What would be the 'right' decision here? Can we cater for both while having a sane default, or do we have to compromise and choose who has to 'rebuild the (ruby) world'?

As far as I've seen within nixpkgs, typically there's a tendency to enable most or all features. I think that's most common within package management in general. But I might be mistaken and we might have some guidelines on this. I haven't checked, please let me know if there's some guidance.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125260
