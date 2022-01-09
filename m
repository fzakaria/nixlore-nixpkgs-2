From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lib.types.*.check`: return a message
Date: Sun, 09 Jan 2022 19:14:40 +0000
Message-ID: <154178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154178
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

We can improve type error messages by returning a string instead of `false`.

The module system can improve its error messages with these strings.

Other users of `types` can benefit from this too, for example validating configuration parameters in Nixpkgs, such as #153740

To implement this without breaking anything, we can make this variation of the type checking function optional.

So we'll keep the `check : any -> bool` attribute on types, add `getErrorMessage : any -> nullOr str` and add helper functions that are compatible with old / out-of-tree types.

One helper would be `getTypeErrorMessage: type -> a -> nullOr str` which returns a generic message like `"value is not of type ${type.description}"`.

Another helper could be `validate : type -> a -> a` which uses `getTypeErrorMessage` to throw an error message as appropriate. It could also transform the value; supporting the `coerceTo` type.

We could deprecate the `check` attr at some point, by logging when `lib.types.*.check` is used.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154178
