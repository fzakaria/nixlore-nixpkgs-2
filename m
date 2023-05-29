From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue for Darwin stdenv LLVM update
Date: Mon, 29 May 2023 01:29:05 +0000
Message-ID: <234710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234710
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a tracking issue to update the version of LLVM in the Darwin stdenv. I am breaking this out of #229786 into a tracking issue so I can submit and track PRs for the work I have done while I work through the ofborg outPath check failures. The longer I wait, the greater the risk of merge conflicts.

This issue was prompted by #229210 because the 13.3 SDK requires a newer Clang than the Darwin stdenv provides currently. To facilitate easier LLVM updates in the future, I have created a PR to rework the Darwin stdenv to decouple it from the versions of programs included in the bootstrap tools. I have also reworked it to follow the patterns used in the Linux stdenv.

See the comments in PR<tbd> explaining the rework. My hope is it will make maintenance easier and more approachable. It should also make experimentation a little safer due to evaluation-time failures that stop “obvious” mistakes from turning into wasted build time. Possible areas for future exploration: removing ICU (in favor of the icu in nixpkgs) and libiconv (in favor of libiconvReal), using LTO during bootstrap.

### LLVM Update PR

- [x] #241692

### Previous PR

- #229786

### Rework Prerequisite PRs

These PRs are required for the stdenv bump. They reflect breakage due to stricter checks by clang or as required by the stdenv rework. Most of these PRs are required for clang 15. Some are required for clang 16. They should work with clang 11.

- [x] #234859
- [x] #234857
- [x] #234869
- [x] #237348
- [x] #234714
- [x] #234870
- [x] #234854
- [x] #234855
- [x] #234861
- [x] #235052

This PR was dropped.

- #234856

### LLVM Bump Prerequisite PRs

These PRs are not required for the rework, but they are required prior to the bump because it prevents the bootstrap from completing with clang 16.

- [x] #245282
- [x] #237429
- [x] #240654
- [x] #240433
- [x] #235624
- [x]  #247066
- [x] #240645
- [x] #240644

### Related PRs

These fail to build due to the changes or pertain to some other issue uncovered while working on the bump. They are not required for the bump, but they’ll make it go more smoothly after it is merged.

- [x] #253740
- [x] #262818
- [x] #263782
- [x] #234863
- [x] #264246
- [x] #263784
- [x] #243530
- [x] #243537
- [x] #259300
- [x] #240642
- [x] #234866
- [x] #240724
- [x] #248722
- [x] #262659
- [x] #262580
- [x] #243540
- [x] #263778
- [x] #262567
- [x] #245640
- [x] #235487
- [x] #241178
- [x] #262663
- [x] #241354
- [x] #242094
- [x] #243547
- [x] #259862
- [x] #253704
- [x] #235498
- [x] #251447
- [x] #235120
- [x] #252245
- [x] #241870
- [x] #253530
- [x] #252438
- [x] #262825
- [x] #243478
- [x] #234715
- [x] #262660
- [x] #253726
- [x] #253746
- [x] #240640
- [x] #243555
- [x] #253782
- [x] #235501
- [x] #234117
- [x] #252255
- [x] #259285
- [x] #253724
- [x] #243558
- [x] #262820
- [x] #259274
- [x] #234219
- [x] #253026
- [x] #235506
- [x] #245644
- [x] #261253
- [x] #253532
- [x] #259869
- [x] #254015
- [x] #245452
- [x] #245603
- [x] #253762
- [x] #253009
- [x] #263674
- [x] #263847
- [x] #253730
- [x] #253947
- [x] #234865
- [x] #253338
- [x] #262816
- [x] #244250
- [x] #253040
- [x] #234864
- [x] #253031
- [x] #252661
- [x] #253534
- [x] #253531
- [x] #253731
- [x] #234868
- [x] #245813
- [x] #242749
- [x] #253701
- [x] #253699
- [x] #259727
- [x] #243527
- [x] #245641
- [x] #245806
- [x] #262810
- [x] #253725
- [x] #245816
- [x] #235121
- [x] #262809
- [x] #261764
- [x] #252484
- [x] #253727
- [x] #246660
- [x] #235503
- [x] #246670
- [x] #253336
- [x] #246691

These PRs were dropped.

- #235505
- #234900

These are Darwin sandbox-related fixes. They’re not strictly necessary, but they allow Darwin users to build more things with the sandbox enabled.

- [x] #234106
- [x] #234119
- [x] #234132
- [x] #234129
- [x] #234115
- [x] #234111
- [x] #234122
- [x] #234125

This fix is related to running the store on case-sensitive APFS. It’s the first thing that has broken for me. Most case sensitivity issues during builds are due to `/tmp` being insensitive.

- [x]  #234105 (this fix should be included upstream in 1.11.2).

This issue is SIP-related, which shouldn’t affect most users.

- [x] #259156

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234710
