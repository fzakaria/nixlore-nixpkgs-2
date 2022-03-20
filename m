From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] docs: expand explanation of patchShebangs hook
Date: Sun, 20 Mar 2022 02:00:11 +0000
Message-ID: <121015.c1073148493@nixpkgs.nixlore.dev>
In-Reply-To: <121015@nixpkgs.nixlore.dev>
References: <121015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121015#issuecomment-1073148493
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer permalinks precisely for the reasons you outlined. As someone who writes docs, the consideration what to do when a link is outdated is most important to me:

- for master link, I need to find out when the part of manual containing the link was changed, find Nixpkgs commit which master pointed to at that time, look at the link contents and then find the corresponding new place. And I am not even mentioning how to find if the link is incorrect.
- for permalink, I can simply compare it with master and when the lines the links point to differ, I can look for the old contents (either in tree or in `git log -p`).

Yes, a new linking scheme such as the one John would resolve this more elegantly. But it is significantly more work than just using the permalink, even though it is essentially the same solution. The main difference is that the new scheme would store the snippet as a part of a link, whereas the permalink scheme stores the snippet in the link target. Yes, the former would allow for more flexibility (e.g. using regexes) but again, I am not sure it is worth the effort.

---

And yes, all of those are at least partially automatable but until we have such automatization, the permalinks make most sense to me, as [mentioned above](https://github.com/NixOS/nixpkgs/pull/121015#discussion_r830547658).
