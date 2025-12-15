From: "jmickelin" <jmickelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx-engines.table-other does not work
Date: Mon, 15 Dec 2025 15:09:23 +0000
Message-ID: <126748.c3656165014@nixpkgs.nixlore.dev>
In-Reply-To: <126748@nixpkgs.nixlore.dev>
References: <126748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126748#issuecomment-3656165014
X-GitHub-Login: jmickelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I oppose this, because i18n.inputMethod.fcitx5.settings can do this already. A convention option isn't necessary. But we can add a documentation about it.

I don't fully agree. The format for this particular section of the config file (see above) creates an ad-hoc INI list by writing a bunch of key-value pairs, where the keys are integers listed in order. So my suggestion for an option would accumulate the given values using a `listOf` and then fold it into an attrset suitable for plugging into the right section in the INI.

For all the other options, you make a good point, but the `[Behavior/DisabledAddons]` section is weird and low-level.

> I oppose this because it break original packages into smaller ones which isn't provided by upstream. IMO, packages should keep upstream codebase and functionalities in the same unit. Upstream packs them togather, and they should be in one package as well in nixpkgs without seperating them by `module-*`, `pinyin` and etc.

I _thought_, maybe incorrectly, that there is precedent for Nixpkgs splitting up monolithic repos into logical packages (though I can't think of any off the top of my head; I'll update you if I remember any). Is there any packaging guideline that says that they must be kept as one unit?

If so, how about some alternative solutions? I think it's very important that the caveats about the risky features should be discoverable to users, for instance through a package search. So what about one of these options:

- The default package remains as-is, but an additional package `fcitx5-chinese-addons-minimal` is added. It would disable all the build flags for CloudPinyin (and all other optional modules, cloud connected or not, to make it true to its name).
- The default package adds more `outputs` to its derivation. The default `out` could remain as-is to avoid breaking changes, but specific outputs could be added for just `table` or just `pinyin`. Not as discoverable via any of the search tools I am using, but at least the caveat will be made explicit in the code.
- Split the package as I suggested above, but put them in their own namespace, and keep the current monolithic package as-is in the top level.

But this is only if we're concluding that a breaking change must be avoided at all costs. I don't think it does.

> New options to control these features sounds great. But they should be open by default because these cmake flags are open by default and avoid breaking existing users. PR is welcome.

I see your point, but fixing the `fcitx5-table-*` packages (which currently do nothing) is already a breaking change -- only a silent one. Users may be running systems where they're installed, without realizing they're broken. The Latex input mode in particular gives a false sense of working, because `fcitx5` core contains a Latex table, which is easily confused with the `table-other` table. (It's accessible using the QuickPhrase addon; It tricked me for a long time, for instance.) If the dependency is fixed without much fanfare, the dormant packages will start working, and the new dependencies pulled in will change the system's behavior in a non-intuitive and potentially risky way.

What I was actually suggesting above was to deliberately _make it_ a breaking change. This would force users to manually intervene and assess the security impact before deciding how to proceed. Obviously it would have to be done properly with deprecation warnings and documenting it properly in the release notes, but I still think it's better than the alternative. The choice comes down to whether to make it a breaking change for users of `chinese-addons` or `fcitx5-tables-*`, or both.

And I do want to stress that this _is_ a security concern in my eyes. [Even the Fcitx project says so, though the wording downplays it somewhat](https://fcitx-im.org/wiki/Cloudpinyin#Potential_Security_Issue). So the new dependency and the new behavior that comes with it can't be forced upon users who did not previously install it deliberately. Not without their explicit knowledge. A loud and clear breaking change is a warning bell and a feature here. 

To be clear, I don't want to imply that the functionality should be removed, because obviously users around the world do depend on it. But they all have their own threat models and should also be allowed to make an assessment about it. Maybe this warrants some wider discussion. Should we ping the security team to get more eyes on it?

> The upstream build doesn't mention chinese-addon. You should report implicit dependencies to the upstream instead of here.

Will do. Funnily enough, the `table` addon used to be part of core in Fcitx 4, but they split it out along with the Chinese input methods...

I'll voice my greater concerns to them about the cloud communication as well, though I doubt they will see the value of setting the build flags to default disabled. So Nixpkgs, like other distros, will have to make a choice on whether to override this or not. I think opt-in is the correct behavior, as mentioned, as does Debian, evidently. Maybe I could convince them to make them disabled when creating the default config at least.

> It is a better method to document implicit dependencies in nixpkgs for users so as to know what they should do instead of implicit handling.

I think this is a fine approach, but not when there are potential gotchas involved with the default behavior, and little to no indication to unsuspecting users that anything like it is even on the table.

> Dependencies are divided into two parts: buildtime and runtime. There is no buildtime deps for fcitx5-table-* in qt, so they are put out of qt.

I see. So it seems that `fcitx5-chinese-addons` is only grouped with the Qt stuff because it has its own Qt-based GUI for the completions? But then again, there are hundreds upon hundreds of other standalone programs that use QT for the GUI, but they aren't put in that scope. I thought it was intended for things that extended the functionality of QT itself (like `fcitx5-qt`, I suppose).

I don't see that for the `table` input methods, whose main purpose are to be just that -- input methods -- and not a Qt integration. The coupling between the extra tables and the code required to read them is a lot more central than whether one of them happens to use Qt instead of GTK.

Mixing and splitting modules of non-QT program based on _how_ they accomplish their purpose instead of _what_ they are for sounds like the diamond problem to me... But this isn't my main issue, so I will take your word for this being the way to go.
