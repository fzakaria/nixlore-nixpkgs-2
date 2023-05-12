From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lib.pushDownProperties` visibility change breaks external users
Date: Fri, 12 May 2023 07:34:10 +0000
Message-ID: <231427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231427
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
- `lib.modules.pushDownProperties` (and adjacent functions) were made private in #197547.
- this change was made under the assumption that any users outside nixpkgs could switch to more explicit APIs without loss.
- at least one known use-case seems to show that assumption doesn't strictly hold.

### Expected behavior
at the request of @roberth, the intent of this report is to make known any external users that are dependent on the private functions: `lib.modules.{applyModuleArgsIfFunction,dischargeProperties,evalOptionValue,mergeModules,pushDownProperties,unifyModuleSyntax}`. from there we can decide how to balance serving those use cases against the desire to lift internal restrictions around the modules system.

if you have a use-case which depends on these private functions, please make it known in this thread.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231427
