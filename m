From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pr-template: Move contributor instructions to CONTRIBUTING.md
Date: Fri, 16 Jun 2023 13:33:17 +0000
Message-ID: <238019.c1594685039@nixpkgs.nixlore.dev>
In-Reply-To: <238019@nixpkgs.nixlore.dev>
References: <238019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238019#issuecomment-1594685039
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to rehash some of the matrix chatter from yesterday:

most of the tests should get run by the CI, the contributor shouldn't need to run them locally
(but may want to, so we should point out they exist and how to use them in the contributing guidelines)

which is to say, anyone reviewing a PR will know these tests get run because CI does so
and the contributor saying they already did so adds no value to the reviewer

whether release notes have been added should be obvious from the diff
so a checkbox for that serves primarily as a reminder to write release notes
(still very valuable!)

i think the overall motivation is to
1. clarify things for new contributors
2. reduce irrelevant information presented to reviewers

which i think leaves the following points we want in the template:
1. high level summary of what the PR does
2. what tests did the contributor perform that aren't performed by the CI (manual checks, nixpkgs-review?)
3. on what platform did they they perform their actions
4. did the contributor have the contributing guidelines in mind when making these changes?
5. some non-binary indication of care having been taken in drafting the PR (mostly my opinion, but i feel like that's being lost in the current draft (contributing.md checkbox kinda asks this already though))



what about something like this?:

## Changes
- [ ] are made with CONTRIBUTING.md in mind
- [ ] include major or breaking changes

### Description
- Move contributor instructions to CONTRIBUTING.md
- Use semantically valid H2 tags for level-2 headings.

## Manual tests
- [ ] changes actually work
- [ ] ran `nixpkgs-review`

### Performed on:
- Linux
  - [ ] x86-64
  - [ ] aarch64
- Darwin
  - [ ] x86-64
  - [ ] aarch64
  - [ ] with `sandbox = true`
