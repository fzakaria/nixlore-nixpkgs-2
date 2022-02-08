From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bad UX: extraPostFetch vs postFetch
Date: Tue, 08 Feb 2022 14:45:04 +0000
Message-ID: <158629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158629
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most fetchers have a `postFetch` attribute that runs code after the fetch occurs. Meanwhile, `fetchzip` already sets `postFetch`, and so it exposes `extraPostFetch` if you want to add something on after.

This is inconsistent UX in general, but the bigger problem is that `fetchFromGitHub` sometimes uses `fetchGit` and sometimes `fetchZip`, depending on the options you provide. This means that someone could write a `fetchFromGitHub` using `extraPostFetch`, and then come along and add a `fetchSubmodules = true;`, and all of a sudden it breaks, because now it's expecting `postFetch` instead. This seems really bad to me.

### Notify maintainers
not sure who to @ since the `fetch`ers don't have maintainers listed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158629
