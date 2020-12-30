From: "anhdle14" <anhdle14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] checkov: init at 1.0.674
Date: Wed, 30 Dec 2020 11:29:36 +0000
Message-ID: <107028.c752437157@nixpkgs.nixlore.dev>
In-Reply-To: <107028@nixpkgs.nixlore.dev>
References: <107028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107028#issuecomment-752437157
X-GitHub-Login: anhdle14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien  @SuperSandro2000  I will fix all the commits one the changes are all agreed. 

---

I want to ask on another part when moving `propagatedBuildInputs` to `buildInputs`.

This is the problem of moving `lark-parser 0.7.8` from `propagatedBuildInputs` to `buildInputs` in `bc-python-hcl2/default.nix`.

- Both `checkov` and `bc-python-hcl2` share the `lark-parser` requirements and they have to be the same version to build successfully.
- After testing, I think if switch to `buildInputs` I may need to patch it twice (`checkov/default.nix`, and `bc-python-hcl2/default.nix`). So I think it is best to include a lark-parser pinned version at `0.7.8` or just use `propagatedBuildInputs`.

I need your comments on the findings. Thank you!
