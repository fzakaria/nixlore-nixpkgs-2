From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.35.1 -> 2.35.2
Date: Wed, 13 Apr 2022 07:03:11 +0000
Message-ID: <168412.c1097632027@nixpkgs.nixlore.dev>
In-Reply-To: <168412@nixpkgs.nixlore.dev>
References: <168412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168412#issuecomment-1097632027
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing failures when building `gitFulll`, already visibile for 2.35.1 on staging as well.
```
t3910-mac-os-precompose.sh ......................... Dubious, test returned 1 (wstat 256, 0x100)
Failed 10/25 subtests 
        (1 TODO test unexpectedly succeeded)
```
```
t0021-conversion.sh ................................ Dubious, test returned 1 (wstat 256, 0x100)
Failed 1/41 subtests 
        (less 9 skipped subtests: 31 okay)
```
tests
<pre>
t0013-sha1dc.sh .................................... ok
t0029-core-unsetenvvars.sh ......................... skipped: skipping Windows-specific tests
t0009-prio-queue.sh ................................ ok
t0005-signals.sh ................................... ok
t0004-unwritable.sh ................................ ok
t0051-windows-named-pipe.sh ........................ ok
t0018-advice.sh .................................... ok
t0024-crlf-archive.sh .............................. ok
t0023-crlf-am.sh ................................... ok
t0025-crlf-renormalize.sh .......................... ok
t0022-crlf-rename.sh ............................... ok
t0014-alias.sh ..................................... ok
t0069-oidtree.sh ................................... ok
t0007-git-var.sh ................................... ok
t0062-revision-walking.sh .......................... ok
t0065-strcmp-offset.sh ............................. ok
t0055-beyond-symlinks.sh ........................... ok
t0017-env-helper.sh ................................ ok
t0204-gettext-reencode-sanity.sh ................... ok
t0203-gettext-setlocale-sanity.sh .................. ok
t0032-reftable-unittest.sh ......................... ok
t0016-oidmap.sh .................................... ok
t0011-hashmap.sh ................................... ok
t0026-eol-config.sh ................................ ok
t0303-credential-external.sh ....................... skipped: used to test external credential helpers
t0070-fundamental.sh ............................... ok
t0068-for-each-repo.sh ............................. ok
t0067-parse_pathspec_file.sh ....................... ok
t0200-gettext-basic.sh ............................. ok
t0101-at-syntax.sh ................................. ok
t0015-hash.sh ...................................... ok
t1003-read-tree-prefix.sh .......................... ok
t0002-gitfile.sh ................................... ok
t0071-sort.sh ...................................... ok
t0211-trace2-perf.sh ............................... ok
t0019-json-writer.sh ............................... ok
t0066-dir-iterator.sh .............................. ok
t0202-gettext-perl.sh .............................. ok
t0095-bloom.sh ..................................... ok
t0063-string-list.sh ............................... ok
t0050-filesystem.sh ................................ ok
t0056-git-C.sh ..................................... ok
t0091-bugreport.sh ................................. ok
t1009-read-tree-new-index.sh ....................... ok
t0041-usage.sh ..................................... ok
t0064-oid-array.sh ................................. ok
t1008-read-tree-overlay.sh ......................... ok
t0100-previous.sh .................................. ok
t0210-trace2-normal.sh ............................. ok
t0061-run-command.sh ............................... ok
t1022-read-tree-partial-clone.sh ................... ok
t0500-progress-display.sh .......................... ok
t1304-default-acl.sh ............................... ok
t1010-mktree.sh .................................... ok
t1100-commit-tree-options.sh ....................... ok
t1310-config-default.sh ............................ ok
t1021-rerere-in-workdir.sh ......................... ok
t0110-urlmatch-normalization.sh .................... ok
t1090-sparse-checkout-scope.sh ..................... ok
t0212-trace2-event.sh .............................. ok
t1350-config-hooks-path.sh ......................... ok
t1015-read-index-unmerged.sh ....................... ok
t1307-config-blob.sh ............................... ok
t1051-large-conversion.sh .......................... ok
t1005-read-tree-reset.sh ........................... ok
t1408-packed-refs.sh ............................... ok
t1309-early-config.sh .............................. ok
t1303-wacky-config.sh .............................. ok
t1302-repo-version.sh .............................. ok
t1407-worktree-ref-store.sh ........................ ok
t1020-subdirectory.sh .............................. ok
t1412-reflog-loop.sh ............................... ok
t0030-stripspace.sh ................................ ok
t1306-xdg-files.sh ................................. ok
t1014-read-tree-confusing.sh ....................... ok
t0040-parse-options.sh ............................. ok
t1406-submodule-ref-store.sh ....................... ok
t1060-object-corruption.sh ......................... ok
t1420-lost-found.sh ................................ ok
t0003-attributes.sh ................................ ok
t1007-hash-object.sh ............................... ok
t1403-show-ref.sh .................................. ok
t1409-avoid-packing-refs.sh ........................ ok
t1405-main-ref-store.sh ............................ ok
t1413-reflog-detach.sh ............................. ok
t1509-root-work-tree.sh ............................ skipped: Test requiring writable / skipped. Read this test if you want to run it
t1004-read-tree-m-u-wf.sh .......................... ok
t1012-read-tree-df.sh .............................. ok
t1308-config-set.sh ................................ ok
t0020-crlf.sh ...................................... ok
t1414-reflog-walk.sh ............................... ok
t1411-reflog-show.sh ............................... ok
t1305-config-include.sh ............................ ok
t0028-working-tree-encoding.sh ..................... ok
t1416-ref-transaction-hooks.sh ..................... ok
t1011-read-tree-sparse-checkout.sh ................. ok
t1401-symbolic-ref.sh .............................. ok
t1515-rev-parse-outside-repo.sh .................... ok
t1505-rev-parse-last.sh ............................ ok
t1601-index-bogus.sh ............................... ok
t0006-date.sh ...................................... ok
t2002-checkout-cache-u.sh .......................... ok
t2005-checkout-index-symlinks.sh ................... ok
t1513-rev-parse-prefix.sh .......................... ok
t1502-rev-parse-parseopt.sh ........................ ok
t1415-worktree-refs.sh ............................. ok
t1503-rev-parse-verify.sh .......................... ok
t2007-checkout-symlink.sh .......................... ok
t2009-checkout-statinfo.sh ......................... ok
t1600-index.sh ..................................... ok
t2014-checkout-switch.sh ........................... ok
t2003-checkout-cache-mkdir.sh ...................... ok
t1511-rev-parse-caret.sh ........................... ok
t2010-checkout-ambiguous.sh ........................ ok
t2000-conflict-when-checking-files-out.sh .......... ok
t2008-checkout-subdir.sh ........................... ok
t1514-rev-parse-push.sh ............................ ok
t2011-checkout-invalid-head.sh ..................... ok
t2015-checkout-unborn.sh ........................... ok
t1504-ceiling-dirs.sh .............................. ok
t2006-checkout-index-basic.sh ...................... ok
t0001-init.sh ...................................... ok
t1001-read-tree-m-2way.sh .......................... ok
t0300-credentials.sh ............................... ok
t2019-checkout-ambiguous-ref.sh .................... ok
t1506-rev-parse-diagnosis.sh ....................... ok
t2021-checkout-overwrite.sh ........................ ok
t2081-parallel-checkout-collisions.sh .............. ok
t2050-git-dir-relative.sh .......................... ok
t2022-checkout-paths.sh ............................ ok
t1508-at-combinations.sh ........................... ok
t1002-read-tree-m-u-2way.sh ........................ ok
t2025-checkout-no-overlay.sh ....................... ok
t2027-checkout-track.sh ............................ ok
t1417-reflog-updateref.sh .......................... ok
t2023-checkout-m.sh ................................ ok
t2100-update-cache-badpath.sh ...................... ok
t2004-checkout-cache-temp.sh ....................... ok
t2102-update-index-symlinks.sh ..................... ok
t2017-checkout-orphan.sh ........................... ok
t1050-large.sh ..................................... ok
t1512-rev-parse-disambiguation.sh .................. ok
t2101-update-index-reupdate.sh ..................... ok
t1402-check-ref-format.sh .......................... ok
t1501-work-tree.sh ................................. ok
t0090-cache-tree.sh ................................ ok
t2104-update-index-skip-worktree.sh ................ ok
t1507-rev-parse-upstream.sh ........................ ok
t2106-update-index-assume-unchanged.sh ............. ok
t2105-update-index-gitfile.sh ...................... ok
t0302-credential-store.sh .......................... ok
t1430-bad-ref-name.sh .............................. ok
t2202-add-addremove.sh ............................. ok
t2026-checkout-pathspec-file.sh .................... ok
t2103-update-index-ignore-missing.sh ............... ok
t1410-reflog.sh .................................... ok
t2070-restore.sh ................................... ok
t2072-restore-pathspec-file.sh ..................... ok
t2201-add-update-typechange.sh ..................... ok
t2107-update-index-basic.sh ........................ ok
t3002-ls-files-dashpath.sh ......................... ok
t1700-split-index.sh ............................... ok
t3006-ls-files-long.sh ............................. ok
t2060-switch.sh .................................... ok
t2300-cd-to-toplevel.sh ............................ ok
t3005-ls-files-relative.sh ......................... ok
t0301-credential-cache.sh .......................... ok
t3004-ls-files-basic.sh ............................ ok
t3003-ls-files-exclude.sh .......................... ok
t3009-ls-files-others-nonsubmodule.sh .............. ok
t3008-ls-files-lazy-init-name-hash.sh .............. ok
t2200-add-update.sh ................................ ok
t3020-ls-files-error-unmatch.sh .................... ok
t1091-sparse-checkout-builtin.sh ................... ok
t2404-worktree-config.sh ........................... ok
t3012-ls-files-dedup.sh ............................ ok
t2401-worktree-prune.sh ............................ ok
t3010-ls-files-killed-modified.sh .................. ok
t0010-racy-git.sh .................................. ok
t2018-checkout-branch.sh ........................... ok
t2082-parallel-checkout-attributes.sh .............. ok
t2012-checkout-last.sh ............................. ok
t1000-read-tree-m-3way.sh .......................... ok
t3103-ls-tree-misc.sh .............................. ok
t2020-checkout-detach.sh ........................... ok
t3102-ls-tree-wildcards.sh ......................... ok
t3000-ls-files-others.sh ........................... ok
t3205-branch-color.sh .............................. ok
t3050-subprojects-fetch.sh ......................... ok
t3001-ls-files-others-exclude.sh ................... ok
t0012-help.sh ...................................... ok
t2030-unresolve-info.sh ............................ ok
t3060-ls-files-with-tree.sh ........................ ok
t3011-common-prefixes-and-directory-traversal.sh ... ok
t3040-subprojects-basic.sh ......................... ok
t3100-ls-tree-restrict.sh .......................... ok
t3302-notes-index-expensive.sh ..................... ok
t2204-add-ignored.sh ............................... ok
t3101-ls-tree-dirname.sh ........................... ok
t3211-peel-ref.sh .................................. ok
t3304-notes-mixed.sh ............................... ok
t3307-notes-man.sh ................................. ok
t2203-add-intent.sh ................................ ok
t1500-rev-parse.sh ................................. ok
t3204-branch-name-interpretation.sh ................ ok
t3300-funny-names.sh ............................... ok
t3320-notes-merge-worktrees.sh ..................... ok
t3409-rebase-environ.sh ............................ ok
t3306-notes-prune.sh ............................... ok
t3408-rebase-multi-line.sh ......................... ok
t3201-branch-contains.sh ........................... ok
t3007-ls-files-recurse-submodules.sh ............... ok
t2406-worktree-repair.sh ........................... ok
t3405-rebase-malformed.sh .......................... ok
t3202-show-branch.sh ............................... ok
t2405-worktree-submodule.sh ........................ ok
===(    4491;7  18/?  149/?  20/?  30/?  5/?  208/?  23/?  140/?... )===application-specific initialization failed: no display name and no $DISPLAY environment variable
Error in startup script: no display name and no $DISPLAY environment variable
    while executing
"load /nix/store/6jidwryb3swkxi66vn8x27bdr0yg8i8h-tk-8.6.11/lib/libtk8.6.so Tk"
    ("package ifneeded Tk 8.6.11" script)
    invoked from within
"package require Tk"
    (file "/nix/store/s7l1n26w27vcdfdwxrfrdsiw9bzfv0h9-git-with-svn-2.35.2/bin/gitk" line 10)
t3417-rebase-whitespace-fix.sh ..................... ok
t3419-rebase-patch-id.sh ........................... ok
t2501-cwd-empty.sh ................................. ok
t3427-rebase-subtree.sh ............................ ok
t2403-worktree-move.sh ............................. ok
t2402-worktree-list.sh ............................. ok
t2024-checkout-dwim.sh ............................. ok
t3429-rebase-edit-todo.sh .......................... ok
t3428-rebase-signoff.sh ............................ ok
t3402-rebase-merge.sh .............................. ok
t3406-rebase-message.sh ............................ ok
t2071-restore-patch.sh ............................. ok
t3413-rebase-hook.sh ............................... ok
t3308-notes-merge.sh ............................... ok
t3416-rebase-onto-threedots.sh ..................... ok
t3423-rebase-reword.sh ............................. ok
t3203-branch-output.sh ............................. ok
t1006-cat-file.sh .................................. ok
t2016-checkout-patch.sh ............................ ok
t2500-untracked-overwriting.sh ..................... ok
t1404-update-ref-errors.sh ......................... ok
t3401-rebase-and-am-rename.sh ...................... ok
t3422-rebase-incompatible-options.sh ............... ok
t0060-path-utils.sh ................................ ok
t3435-rebase-gpg-sign.sh ........................... skipped: skip all test rebase --[no-]gpg-sign, gpg not available
t3412-rebase-root.sh ............................... ok
t3407-rebase-abort.sh .............................. ok
t3424-rebase-empty.sh .............................. ok
t0410-partial-clone.sh ............................. ok
t3514-cherry-pick-revert-gpg.sh .................... skipped: skip all test {cherry-pick,revert} --[no-]gpg-sign, gpg not available
t3503-cherry-pick-root.sh .......................... ok
t3500-cherry.sh .................................... ok
t3703-add-magic-pathspec.sh ........................ ok
t3702-add-edit.sh .................................. ok
t3601-rm-pathspec-file.sh .......................... ok
t3425-rebase-topology-merges.sh .................... ok
t3309-notes-merge-auto-resolve.sh .................. ok
t3210-pack-refs.sh ................................. ok
t3310-notes-merge-manual-resolve.sh ................ ok
t3403-rebase-skip.sh ............................... ok
t3505-cherry-pick-empty.sh ......................... ok
t3502-cherry-pick-merge.sh ......................... ok
t3206-range-diff.sh ................................ ok
t3506-cherry-pick-ff.sh ............................ ok
t3704-add-pathspec-file.sh ......................... ok
t1300-config.sh .................................... ok
t3602-rm-sparse-checkout.sh ........................ ok
t3509-cherry-pick-merge-df.sh ...................... ok
t3504-cherry-pick-rerere.sh ........................ ok
t3902-quoted.sh .................................... ok
t3434-rebase-i18n.sh ............................... ok
t3501-revert-cherry-pick.sh ........................ ok
t3908-stash-in-worktree.sh ......................... ok
t4000-diff-format.sh ............................... ok
t3909-stash-pathspec-file.sh ....................... ok
t4004-diff-rename-symlink.sh ....................... ok
t4003-diff-rename-1.sh ............................. ok
t4005-diff-rename-2.sh ............................. ok
t3907-stash-show-config.sh ......................... ok
t0052-simple-ipc.sh ................................ ok
t3508-cherry-pick-many-commits.sh .................. ok
t4006-diff-mode.sh ................................. ok
t4007-rename-3.sh .................................. ok
t1400-update-ref.sh ................................ ok
t4009-diff-rename-4.sh ............................. ok
t3433-rebase-across-mode-change.sh ................. ok
t3400-rebase.sh .................................... ok
t3431-rebase-fork-point.sh ......................... ok
t3705-add-sparse-checkout.sh ....................... ok
t4011-diff-symlink.sh .............................. ok
t4008-diff-break-rewrite.sh ........................ ok
t4016-diff-quote.sh ................................ ok
t3437-rebase-fixup-options.sh ...................... ok
t3700-add.sh ....................................... ok
t3511-cherry-pick-x.sh ............................. ok
t3910-mac-os-precompose.sh ......................... Dubious, test returned 1 (wstat 256, 0x100)
Failed 10/25 subtests
        (1 TODO test unexpectedly succeeded)
t3920-crlf-messages.sh ............................. ok
t4010-diff-pathspec.sh ............................. ok
t4025-hunk-header.sh ............................... ok
t4001-diff-rename.sh ............................... ok
t4024-diff-optimize-common.sh ...................... ok
t2080-parallel-checkout-basics.sh .................. ok
t4022-diff-rewrite.sh .............................. ok
t4021-format-patch-numbered.sh ..................... ok
t4028-format-patch-mime-headers.sh ................. ok
t3436-rebase-more-options.sh ....................... ok
t4029-diff-trailing-space.sh ....................... ok
t4023-diff-rename-typechange.sh .................... ok
t0021-conversion.sh ................................ Dubious, test returned 1 (wstat 256, 0x100)
Failed 1/41 subtests
        (less 9 skipped subtests: 31 okay)
t4017-diff-retval.sh ............................... ok
t4012-diff-binary.sh ............................... ok
t3418-rebase-continue.sh ........................... ok
t3415-rebase-autosquash.sh ......................... ok
t4031-diff-rewrite-binary.sh ....................... ok
t4033-diff-patience.sh ............................. ok
t4037-diff-r-t-dirs.sh ............................. ok
t4036-format-patch-signer-mime.sh .................. ok
t4039-diff-assume-unchanged.sh ..................... ok
t1450-fsck.sh ...................................... ok
t3900-i18n-commit.sh ............................... ok
t4043-diff-rename-binary.sh ........................ ok
t4019-diff-wserror.sh .............................. ok
t4026-color.sh ..................................... ok
t4044-diff-index-unique-abbrev.sh .................. ok
t4046-diff-unmerged.sh ............................. ok
t3901-i18n-patch.sh ................................ ok
t4040-whitespace-status.sh ......................... ok
t3904-stash-patch.sh ............................... ok
t4050-diff-histogram.sh ............................ ok
t4020-diff-external.sh ............................. ok
t4049-diff-stat-count.sh ........................... ok
t4042-diff-textconv-caching.sh ..................... ok
t3905-stash-include-untracked.sh ................... ok
t4035-diff-quiet.sh ................................ ok
t4030-diff-textconv.sh ............................. ok
t3507-cherry-pick-conflict.sh ...................... ok
t4054-diff-bogus-tree.sh ........................... ok
t4055-diff-context.sh .............................. ok
t4062-diff-pickaxe.sh .............................. ok
t4027-diff-submodule.sh ............................ ok
t4053-diff-no-index.sh ............................. ok
t4066-diff-emit-delay.sh ........................... ok
t2400-worktree-add.sh .............................. ok
t4065-diff-anchored.sh ............................. ok
t4063-diff-blobs.sh ................................ ok
t4048-diff-combined-binary.sh ...................... ok
t4057-diff-combined-paths.sh ....................... ok
t4102-apply-rename.sh .............................. ok
t4002-diff-basic.sh ................................ ok
t4106-apply-stdin.sh ............................... ok
t4032-diff-inter-hunk-context.sh ................... ok
t4100-apply-stat.sh ................................ ok
t4110-apply-scan.sh ................................ ok
t4101-apply-nonl.sh ................................ ok
t4056-diff-order.sh ................................ ok
t4109-apply-multifrag.sh ........................... ok
t4105-apply-fuzz.sh ................................ ok
t4107-apply-ignore-whitespace.sh ................... ok
t4112-apply-renames.sh ............................. ok
t4113-apply-ending.sh .............................. ok
t3430-rebase-merges.sh ............................. ok
t4064-diff-oidfind.sh .............................. ok
t4118-apply-empty-context.sh ....................... ok
t4059-diff-submodule-not-initialized.sh ............ ok
t4115-apply-symlink.sh ............................. ok
t4123-apply-shrink.sh .............................. ok
t4051-diff-function-context.sh ..................... ok
t4121-apply-diffs.sh ............................... ok
t4117-apply-reject.sh .............................. ok
t4116-apply-reverse.sh ............................. ok
t4058-diff-duplicates.sh ........................... ok
t3420-rebase-autostash.sh .......................... ok
t3301-notes.sh ..................................... ok
t4125-apply-ws-fuzz.sh ............................. ok
t4120-apply-popt.sh ................................ ok
t4104-apply-boundary.sh ............................ ok
t4134-apply-submodule.sh ........................... ok
t4126-apply-empty.sh ............................... ok
t4133-apply-filenames.sh ........................... ok
t4119-apply-config.sh .............................. ok
t4128-apply-root.sh ................................ ok
t4111-apply-subdir.sh .............................. ok
t4130-apply-criss-cross-rename.sh .................. ok
t4131-apply-fake-ancestor.sh ....................... ok
t4114-apply-typechange.sh .......................... ok
t4045-diff-relative.sh ............................. ok
t4068-diff-symmetric-merge-base.sh ................. ok
t4136-apply-check.sh ............................... ok
t4103-apply-binary.sh .............................. ok
t4122-apply-symlink-inside.sh ...................... ok
t4129-apply-samemode.sh ............................ ok
t4127-apply-same-fn.sh ............................. ok
t4138-apply-ws-expansion.sh ........................ ok
t4140-apply-ita.sh ................................. ok
t4061-diff-indent.sh ............................... ok
t4041-diff-submodule-option.sh ..................... ok
t4067-diff-partial-clone.sh ........................ ok
t4132-apply-removal.sh ............................. ok
t4139-apply-escape.sh .............................. ok
t4034-diff-words.sh ................................ ok
t4206-log-follow-harder-copies.sh .................. ok
t4047-diff-dirstat.sh .............................. ok
t3510-cherry-pick-sequence.sh ...................... ok
t4207-log-decoration-colors.sh ..................... ok
t4108-apply-threeway.sh ............................ ok
t4153-am-resume-override-opts.sh ................... ok
t4210-log-i18n.sh .................................. ok
t3421-rebase-topology-linear.sh .................... ok
t4256-am-format-flowed.sh .......................... ok
t4212-log-corrupt.sh ............................... ok
t4254-am-corrupt.sh ................................ ok
t4038-diff-combined.sh ............................. ok
t4135-apply-weird-filenames.sh ..................... ok
t4052-stat-output.sh ............................... ok
t4152-am-subjects.sh ............................... ok
t4258-am-quoted-cr.sh .............................. ok
t4252-am-options.sh ................................ ok
t4257-am-interactive.sh ............................ ok
t4253-am-keep-cr-dos.sh ............................ ok
t5200-update-server-info.sh ........................ ok
t4208-log-magic-pathspec.sh ........................ ok
t5002-archive-attr-pattern.sh ...................... ok
t4201-shortlog.sh .................................. ok
t5301-sliding-window.sh ............................ ok
t4204-patch-id.sh .................................. ok
t3200-branch.sh .................................... ok
t5307-pack-missing-commit.sh ....................... ok
t5306-pack-nobase.sh ............................... ok
t4214-log-graph-octopus.sh ......................... ok
t5004-archive-corner-cases.sh ...................... ok
t4151-am-abort.sh .................................. ok
t5308-pack-detect-duplicates.sh .................... ok
t5311-pack-bitmaps-shallow.sh ...................... ok
t5309-pack-delta-cycles.sh ......................... ok
t5305-include-tag.sh ............................... ok
t4060-diff-submodule-option-diff-format.sh ......... ok
t5001-archive-attr.sh .............................. ok
t5314-pack-cycle-detection.sh ...................... ok
t4209-log-pickaxe.sh ............................... ok
t5003-archive-zip.sh ............................... ok
t4213-log-tabexpand.sh ............................. ok
t5321-pack-large-objects.sh ........................ ok
t5312-prune-corruption.sh .......................... ok
t5315-pack-objects-compression.sh .................. ok
t5313-pack-bounds-checks.sh ........................ ok
t4211-line-log.sh .................................. ok
t5402-post-merge-hook.sh ........................... ok
t4015-diff-whitespace.sh ........................... ok
t5316-pack-delta-depth.sh .......................... ok
t5405-send-pack-rewind.sh .......................... ok
t5325-reverse-index.sh ............................. ok
t5406-remote-rejects.sh ............................ ok
t3800-mktag.sh ..................................... ok
t0008-ignores.sh ................................... ok
t5403-post-checkout-hook.sh ........................ ok
t5322-pack-objects-sparse.sh ....................... ok
t5320-delta-islands.sh ............................. ok
t5404-tracking-branches.sh ......................... ok
t5100-mailinfo.sh .................................. ok
t4300-merge-tree.sh ................................ ok
t1510-repo-setup.sh ................................ ok
t4018-diff-funcname.sh ............................. ok
t5410-receive-pack-alternates.sh ................... ok
t5323-pack-redundant.sh ............................ ok
t5507-remote-environment.sh ........................ ok
t4200-rerere.sh .................................... ok
t5513-fetch-track.sh ............................... ok
t5303-pack-corruption-resilience.sh ................ ok
t5409-colorize-remote-messages.sh .................. ok
t5408-send-pack-stdin.sh ........................... ok
t0000-basic.sh ..................................... ok
t5503-tagfollow.sh ................................. ok
t4203-mailmap.sh ................................... ok
t4124-apply-ws-rule.sh ............................. ok
t5518-fetch-exit-status.sh ......................... ok
t3906-stash-submodule.sh ........................... ok
t5150-request-pull.sh .............................. ok
t5000-tar-tree.sh .................................. ok
t5304-prune.sh ..................................... ok
t5317-pack-objects-filter-objects.sh ............... ok
t5506-remote-groups.sh ............................. ok
t5529-push-errors.sh ............................... ok
t5522-pull-symlink.sh .............................. ok
t5502-quickfetch.sh ................................ ok
t5509-fetch-push-namespaces.sh ..................... ok
t3512-cherry-pick-submodule.sh ..................... ok
t5524-pull-msg.sh .................................. ok
t5525-fetch-tagopt.sh .............................. ok
t5532-fetch-proxy.sh ............................... ok
t5527-fetch-odd-refs.sh ............................ ok
t4205-log-pretty-formats.sh ........................ ok
t5519-push-alternates.sh ........................... ok
t5530-upload-pack-error.sh ......................... ok
t4215-log-skewed-merges.sh ......................... ok
t5539-fetch-http-shallow.sh ........................ skipped: no web server found at '/usr/sbin/apache2'
t5542-push-http-shallow.sh ......................... skipped: no web server found at '/usr/sbin/apache2'
t5541-http-push-smart.sh ........................... skipped: no web server found at '/usr/sbin/apache2'
t5540-http-push-webdav.sh .......................... skipped: no web server found at '/usr/sbin/apache2'
t3513-revert-submodule.sh .......................... ok
t5512-ls-remote.sh ................................. ok
t5523-push-upstream.sh ............................. ok
t5514-fetch-multiple.sh ............................ ok
t5535-fetch-push-symref.sh ......................... ok
t5551-http-fetch-smart.sh .......................... skipped: no web server found at '/usr/sbin/apache2'
t5549-fetch-push-http.sh ........................... skipped: no web server found at '/usr/sbin/apache2'
t5550-http-fetch-dumb.sh ........................... skipped: no web server found at '/usr/sbin/apache2'
t5536-fetch-conflicts.sh ........................... ok
t5407-post-rewrite-hook.sh ......................... ok
t5534-push-signed.sh ............................... ok
t5511-refspec.sh ................................... ok
t5561-http-backend.sh .............................. skipped: no web server found at '/usr/sbin/apache2'
t5554-noop-fetch-negotiator.sh ..................... ok
t5544-pack-objects-hook.sh ......................... ok
t5547-push-quarantine.sh ........................... ok
t5504-fetch-receive-strict.sh ...................... ok
t5538-push-shallow.sh .............................. ok
t5546-receive-limits.sh ............................ ok
t5580-unc-paths.sh ................................. skipped: skipping Windows-only path tests
t5581-http-curl-verbose.sh ......................... skipped: no web server found at '/usr/sbin/apache2'
t5573-pull-verify-signatures.sh .................... ok
t5501-fetch-push-alternates.sh ..................... ok
t5555-http-smart-common.sh ......................... ok
t5548-push-porcelain.sh ............................ ok
t3903-stash.sh ..................................... ok
t4202-log.sh ....................................... ok
t5602-clone-remote-exec.sh ......................... ok
t5608-clone-2gb.sh ................................. skipped: expensive 2GB clone test; enable with GIT_TEST_CLONE_2GB=true
t5609-clone-branch.sh .............................. ok
t5562-http-backend-content-length.sh ............... ok
t5537-fetch-shallow.sh ............................. ok
t5600-clone-fail-cleanup.sh ........................ ok
t5610-clone-detached.sh ............................ ok
t5517-push-mirror.sh ............................... ok
t5560-http-backend-noserver.sh ..................... ok
t5521-pull-options.sh .............................. ok
t1701-racy-split-index.sh .......................... ok
t5615-alternate-env.sh ............................. ok
t5607-clone-bundle.sh .............................. ok
t5611-clone-config.sh .............................. ok
t5570-git-daemon.sh ................................ ok
t5618-alternate-refs.sh ............................ ok
t5613-info-alternate.sh ............................ ok
t5704-protocol-violations.sh ....................... ok
t5605-clone-local.sh ............................... ok
t5582-fetch-negative-refspec.sh .................... ok
t5553-set-upstream.sh .............................. ok
t5528-push-default.sh .............................. ok
t5812-proto-disable-http.sh ........................ skipped: no web server found at '/usr/sbin/apache2'
t4014-format-patch.sh .............................. ok
t5310-pack-bitmaps.sh .............................. ok
t5606-clone-options.sh ............................. ok
t5571-pre-push-hook.sh ............................. ok
t5612-clone-refspec.sh ............................. ok
t4150-am.sh ........................................ ok
t5802-connect-helper.sh ............................ ok
t5603-clone-dirname.sh ............................. ok
t5545-push-options.sh .............................. ok
t5543-atomic-push.sh ............................... ok
t5617-clone-submodules-remote.sh ................... ok
t6001-rev-list-graft.sh ............................ ok
t6000-rev-list-misc.sh ............................. ok
t6004-rev-list-path-optim.sh ....................... ok
t5700-protocol-v1.sh ............................... ok
t6005-rev-list-count.sh ............................ ok
t6008-rev-list-submodule.sh ........................ ok
t6011-rev-list-with-bad-commit.sh .................. ok
t5811-proto-disable-git.sh ......................... ok
t5814-proto-disable-ext.sh ......................... ok
t5400-send-pack.sh ................................. ok
t6013-rev-list-reverse-parents.sh .................. ok
t6014-rev-list-all.sh .............................. ok
t5815-submodule-protos.sh .......................... ok
t5401-update-hooks.sh .............................. ok
t3600-rm.sh ........................................ ok
t4013-diff-various.sh .............................. ok
t5604-clone-reference.sh ........................... ok
t5900-repo-selection.sh ............................ ok
t5701-git-serve.sh ................................. ok
t5705-session-id-in-capabilities.sh ................ ok
t5810-proto-disable-local.sh ....................... ok
t6007-rev-list-cherry-pick-file.sh ................. ok
t5614-clone-submodules-shallow.sh .................. ok
t6100-rev-list-in-order.sh ......................... ok
t5703-upload-pack-ref-in-want.sh ................... ok
t6016-rev-list-graph-simplify-history.sh ........... ok
t6110-rev-list-sparse.sh ........................... ok
t6060-merge-index.sh ............................... ok
t6019-rev-list-ancestry-path.sh .................... ok
t6114-keep-packs.sh ................................ ok
t5531-deep-submodule-push.sh ....................... ok
t3303-notes-subtrees.sh ............................ ok
t6102-rev-list-unexpected-objects.sh ............... ok
t6115-rev-list-du.sh ............................... ok
t6133-pathspec-rev-dwim.sh ......................... ok
t3701-add-interactive.sh ........................... ok
t6017-rev-list-stdin.sh ............................ ok
t5801-remote-helpers.sh ............................ ok
t6040-tracking-info.sh ............................. ok
t5302-pack-index.sh ................................ ok
t6136-pathspec-in-bare.sh .......................... ok
t6130-pathspec-noglob.sh ........................... ok
t6301-for-each-ref-errors.sh ....................... ok
t6131-pathspec-icase.sh ............................ ok
t5505-remote.sh .................................... ok
t6010-merge-base.sh ................................ ok
t6134-pathspec-in-submodule.sh ..................... ok
t6009-rev-list-parent.sh ........................... ok
t6006-rev-list-format.sh ........................... ok
t6113-rev-list-bitmap-filters.sh ................... ok
t5318-commit-graph.sh .............................. ok
t6012-rev-list-simplify.sh ......................... ok
t6132-pathspec-exclude.sh .......................... ok
t3311-notes-merge-fanout.sh ........................ ok
t6401-merge-criss-cross.sh ......................... ok
t6405-merge-symlinks.sh ............................ ok
t6020-bundle-misc.sh ............................... ok
t6135-pathspec-with-attrs.sh ....................... ok
t5813-proto-disable-ssh.sh ......................... ok
t6018-rev-list-glob.sh ............................. ok
t6419-merge-ignorecase.sh .......................... skipped: skipping case insensitive tests - case sensitive file system
t6407-merge-binary.sh .............................. ok
t6413-merge-crlf.sh ................................ ok
t6408-merge-up-to-date.sh .......................... ok
t6404-recursive-merge.sh ........................... ok
t6400-merge-df.sh .................................. ok
t6403-merge-file.sh ................................ ok
t6414-merge-rename-nocruft.sh ...................... ok
t6425-merge-rename-delete.sh ....................... ok
t6003-rev-list-topo-order.sh ....................... ok
t6406-merge-attr.sh ................................ ok
t5300-pack-object.sh ............................... ok
t6428-merge-conflicts-sparse.sh .................... ok
t6431-merge-criscross.sh ........................... ok
t6409-merge-subtree.sh ............................. ok
t6002-rev-list-bisect.sh ........................... ok
t6435-merge-sparse.sh .............................. ok
t6101-rev-parse-parents.sh ......................... ok
t6302-for-each-ref-filter.sh ....................... ok
t6417-merge-ours-theirs.sh ......................... ok
t6411-merge-filemode.sh ............................ ok
t6432-merge-recursive-space-options.sh ............. ok
t5702-protocol-v2.sh ............................... ok
t3404-rebase-interactive.sh ........................ ok
t6418-merge-text-auto.sh ........................... ok
t6111-rev-list-treesame.sh ......................... ok
t6050-replace.sh ................................... ok
t6439-merge-co-error-msgs.sh ....................... ok
t6424-merge-unrelated-index-changes.sh ............. ok
t6427-diff3-conflict-markers.sh .................... ok
t7030-verify-tag.sh ................................ ok
t7031-verify-tag-signed-ssh.sh ..................... ok
t5520-pull.sh ...................................... ok
t6415-merge-dir-to-symlink.sh ...................... ok
t6112-rev-list-filters-objects.sh .................. ok
t6436-merge-overwrite.sh ........................... ok
t7062-wtstatus-ignorecase.sh ....................... ok
t7002-mv-sparse-checkout.sh ........................ ok
t6200-fmt-merge-msg.sh ............................. ok
t7010-setup.sh ..................................... ok
t7005-editor.sh .................................... ok
t3426-rebase-submodule.sh .......................... ok
t7104-reset-hard.sh ................................ ok
t7011-skip-worktree-reading.sh ..................... ok
t7101-reset-empty-subdirs.sh ....................... ok
t7007-show.sh ...................................... ok
t6412-merge-large-rename.sh ........................ ok
t4216-log-bloom.sh ................................. ok
t7012-skip-worktree-writing.sh ..................... ok
t7006-pager.sh ..................................... ok
t7103-reset-bare.sh ................................ ok
t7106-reset-unborn-branch.sh ....................... ok
t6434-merge-recursive-rename-options.sh ............ ok
t7061-wtstatus-ignore.sh ........................... ok
t6429-merge-sequence-rename-caching.sh ............. ok
t7107-reset-pathspec-file.sh ....................... ok
t7113-post-index-change-hook.sh .................... ok
t7060-wtstatus.sh .................................. ok
t6500-gc.sh ........................................ ok
t7008-filter-branch-null-sha1.sh ................... ok
t6501-freshen-objects.sh ........................... ok
t5411-proc-receive-hook.sh ......................... ok
t6430-merge-recursive.sh ........................... ok
t7301-clean-interactive.sh ......................... ok
t6433-merge-toplevel.sh ............................ ok
t6426-merge-skip-unneeded-updates.sh ............... ok
t7402-submodule-rebase.sh .......................... ok
t5601-clone.sh ..................................... ok
t5326-multi-pack-bitmaps.sh ........................ ok
t5533-push-cas.sh .................................. ok
t7414-submodule-mistakes.sh ........................ ok
t7110-reset-merge.sh ............................... ok
t6437-submodule-merge.sh ........................... ok
t7417-submodule-path-url.sh ........................ ok
t5515-fetch-merge-logic.sh ......................... ok
t5324-split-commit-graph.sh ........................ ok
t7409-submodule-detached-work-tree.sh .............. ok
t7413-submodule-is-active.sh ....................... ok
t5552-skipping-fetch-negotiator.sh ................. ok
t7420-submodule-set-url.sh ......................... ok
t7064-wtstatus-pv2.sh .............................. ok
t7105-reset-patch.sh ............................... ok
t7510-signed-commit.sh ............................. ok
t7411-submodule-config.sh .......................... ok
t4137-apply-submodule.sh ........................... ok
t6120-describe.sh .................................. ok
t7516-commit-races.sh .............................. ok
t7515-status-symlinks.sh ........................... ok
t7518-ident-corner-cases.sh ........................ ok
t7102-reset.sh ..................................... ok
t7509-commit-authorship.sh ......................... ok
t7503-pre-commit-and-pre-merge-commit-hooks.sh ..... ok
t7421-submodule-summary-add.sh ..................... ok
t7520-ignored-hook-warning.sh ...................... ok
t7111-reset-table.sh ............................... ok
t7504-commit-msg-hook.sh ........................... ok
t7419-submodule-set-branch.sh ...................... ok
t7514-commit-patch.sh .............................. ok
t7300-clean.sh ..................................... ok
t7201-co.sh ........................................ ok
t7528-signed-commit-ssh.sh ......................... ok
t7412-submodule-absorbgitdirs.sh ................... ok
t7511-status-index.sh .............................. ok
t6402-merge-rename.sh .............................. ok
t7418-submodule-sparse-gitmodules.sh ............... ok
t7525-status-rename.sh ............................. ok
t7612-merge-verify-signatures.sh ................... ok
t7521-ignored-mode.sh .............................. ok
t7526-commit-pathspec-file.sh ...................... ok
t7604-merge-custom-message.sh ...................... ok
t7606-merge-custom.sh .............................. ok
t7605-merge-resolve.sh ............................. ok
t7702-repack-cyclic-alternate.sh ................... ok
t7517-per-repo-email.sh ............................ ok
t7416-submodule-dash-url.sh ........................ ok
t7401-submodule-summary.sh ......................... ok
t7614-merge-signoff.sh ............................. ok
t5616-partial-clone.sh ............................. ok
t6422-merge-rename-corner-cases.sh ................. ok
t7813-grep-icase-iso.sh ............................ ok
t7812-grep-icase-non-ascii.sh ...................... ok
t7608-merge-messages.sh ............................ ok
t7001-mv.sh ........................................ ok
t7507-commit-verbose.sh ............................ ok
t7611-merge-abort.sh ............................... ok
t7701-repack-unpack-unreachable.sh ................. ok
t7811-grep-open.sh ................................. ok
t8004-blame-with-conflicts.sh ...................... ok
t8005-blame-i18n.sh ................................ ok
t7505-prepare-commit-msg-hook.sh ................... ok
t7450-bad-git-dotfiles.sh .......................... ok
t5526-fetch-submodules.sh .......................... ok
t8007-cat-file-textconv.sh ......................... ok
t8008-blame-formats.sh ............................. ok
t7815-grep-binary.sh ............................... ok
t7817-grep-sparse-checkout.sh ...................... ok
t8009-blame-vs-topicbranches.sh .................... ok
t6416-recursive-corner-cases.sh .................... ok
t8010-cat-file-filters.sh .......................... ok
t7403-submodule-sync.sh ............................ ok
t9004-example.sh ................................... ok
t8011-blame-split-file.sh .......................... ok
t7603-merge-reduce-heads.sh ........................ ok
t7703-repack-geometric.sh .......................... ok
t7500-commit-template-squash-signoff.sh ............ ok
t9100-git-svn-basic.sh ............................. skipped: skipping git svn tests, svn not found
t9101-git-svn-props.sh ............................. skipped: skipping git svn tests, svn not found
t9102-git-svn-deep-rmdir.sh ........................ skipped: skipping git svn tests, svn not found
t9104-git-svn-follow-parent.sh ..................... skipped: skipping git svn tests, svn not found
t9103-git-svn-tracked-directory-removed.sh ......... skipped: skipping git svn tests, svn not found
t9105-git-svn-commit-diff.sh ....................... skipped: skipping git svn tests, svn not found
t8006-blame-textconv.sh ............................ ok
t7506-status-submodule.sh .......................... ok
t9106-git-svn-commit-diff-clobber.sh ............... skipped: skipping git svn tests, svn not found
t9003-help-autocorrect.sh .......................... ok
t9107-git-svn-migrate.sh ........................... skipped: skipping git svn tests, svn not found
t4255-am-submodule.sh .............................. ok
t9002-column.sh .................................... ok
t9108-git-svn-glob.sh .............................. skipped: skipping git svn tests, svn not found
t9109-git-svn-multi-glob.sh ........................ skipped: skipping git svn tests, svn not found
t9110-git-svn-use-svm-props.sh ..................... skipped: skipping git svn tests, svn not found
t9111-git-svn-use-svnsync-props.sh ................. skipped: skipping git svn tests, svn not found
t9112-git-svn-md5less-file.sh ...................... skipped: skipping git svn tests, svn not found
t9113-git-svn-dcommit-new-file.sh .................. skipped: skipping git svn tests, svn not found
t7501-commit-basic-functionality.sh ................ ok
t9116-git-svn-log.sh ............................... skipped: skipping git svn tests, svn not found
t9114-git-svn-dcommit-merge.sh ..................... skipped: skipping git svn tests, svn not found
t9117-git-svn-init-clone.sh ........................ skipped: skipping git svn tests, svn not found
t9115-git-svn-dcommit-funky-renames.sh ............. skipped: skipping git svn tests, svn not found
t6600-test-reach.sh ................................ ok
t8003-blame-corner-cases.sh ........................ ok
t9118-git-svn-funky-branch-names.sh ................ skipped: skipping git svn tests, svn not found
t9120-git-svn-clone-with-percent-escapes.sh ........ skipped: skipping git svn tests, svn not found
t9119-git-svn-info.sh .............................. skipped: skipping git svn tests, svn not found
t9122-git-svn-author.sh ............................ skipped: skipping git svn tests, svn not found
t9121-git-svn-fetch-renamed-dir.sh ................. skipped: skipping git svn tests, svn not found
t9123-git-svn-rebuild-with-rewriteroot.sh .......... skipped: skipping git svn tests, svn not found
t9125-git-svn-multi-glob-branch-names.sh ........... skipped: skipping git svn tests, svn not found
t9124-git-svn-dcommit-auto-props.sh ................ skipped: skipping git svn tests, svn not found
t9126-git-svn-follow-deleted-readded-directory.sh .. skipped: skipping git svn tests, svn not found
t9127-git-svn-partial-rebuild.sh ................... skipped: skipping git svn tests, svn not found
t3432-rebase-fast-forward.sh ....................... ok
t9128-git-svn-cmd-branch.sh ........................ skipped: skipping git svn tests, svn not found
t9129-git-svn-i18n-commitencoding.sh ............... skipped: skipping git svn tests, svn not found
t9130-git-svn-authors-file.sh ...................... skipped: skipping git svn tests, svn not found
t9131-git-svn-empty-symlink.sh ..................... skipped: skipping git svn tests, svn not found
t9134-git-svn-ignore-paths.sh ...................... skipped: skipping git svn tests, svn not found
t9133-git-svn-nested-git-repo.sh ................... skipped: skipping git svn tests, svn not found
t9135-git-svn-moved-branch-empty-file.sh ........... skipped: skipping git svn tests, svn not found
t9132-git-svn-broken-symlink.sh .................... skipped: skipping git svn tests, svn not found
t9136-git-svn-recreated-branch-empty-file.sh ....... skipped: skipping git svn tests, svn not found
t9137-git-svn-dcommit-clobber-series.sh ............ skipped: skipping git svn tests, svn not found
t9138-git-svn-authors-prog.sh ...................... skipped: skipping git svn tests, svn not found
t9140-git-svn-reset.sh ............................. skipped: skipping git svn tests, svn not found
t9141-git-svn-multiple-branches.sh ................. skipped: skipping git svn tests, svn not found
t9139-git-svn-non-utf8-commitencoding.sh ........... skipped: skipping git svn tests, svn not found
t7513-interpret-trailers.sh ........................ ok
t9142-git-svn-shallow-clone.sh ..................... skipped: skipping git svn tests, svn not found
t9143-git-svn-gc.sh ................................ skipped: skipping git svn tests, svn not found
t9144-git-svn-old-rev_map.sh ....................... skipped: skipping git svn tests, svn not found
t9145-git-svn-master-branch.sh ..................... skipped: skipping git svn tests, svn not found
t9146-git-svn-empty-dirs.sh ........................ skipped: skipping git svn tests, svn not found
t9147-git-svn-include-paths.sh ..................... skipped: skipping git svn tests, svn not found
t9148-git-svn-propset.sh ........................... skipped: skipping git svn tests, svn not found
t9150-svk-mergetickets.sh .......................... skipped: skipping git svn tests, svn not found
t8013-blame-ignore-revs.sh ......................... ok
t9151-svn-mergeinfo.sh ............................. skipped: skipping git svn tests, svn not found
t9152-svn-empty-dirs-after-gc.sh ................... skipped: skipping git svn tests, svn not found
t9153-git-svn-rewrite-uuid.sh ...................... skipped: skipping git svn tests, svn not found
t9154-git-svn-fancy-glob.sh ........................ skipped: skipping git svn tests, svn not found
t9155-git-svn-fetch-deleted-tag.sh ................. skipped: skipping git svn tests, svn not found
t9156-git-svn-fetch-deleted-tag-2.sh ............... skipped: skipping git svn tests, svn not found
t9157-git-svn-fetch-merge.sh ....................... skipped: skipping git svn tests, svn not found
t9158-git-svn-mergeinfo.sh ......................... skipped: skipping git svn tests, svn not found
t9159-git-svn-no-parent-mergeinfo.sh ............... skipped: skipping git svn tests, svn not found
t9161-git-svn-mergeinfo-push.sh .................... skipped: skipping git svn tests, svn not found
t9160-git-svn-preserve-empty-dirs.sh ............... skipped: skipping git svn tests, svn not found
t9162-git-svn-dcommit-interactive.sh ............... skipped: skipping git svn tests, svn not found
t9163-git-svn-reset-clears-caches.sh ............... skipped: skipping git svn tests, svn not found
t9166-git-svn-fetch-merge-branch-of-branch2.sh ..... skipped: skipping git svn tests, svn not found
t9165-git-svn-fetch-merge-branch-of-branch.sh ...... skipped: skipping git svn tests, svn not found
t9164-git-svn-dcommit-concurrent.sh ................ skipped: skipping git svn tests, svn not found
t9168-git-svn-partially-globbed-names.sh ........... skipped: skipping git svn tests, svn not found
t9167-git-svn-cmd-branch-subproject.sh ............. skipped: skipping git svn tests, svn not found
t9169-git-svn-dcommit-crlf.sh ...................... skipped: skipping git svn tests, svn not found
t9200-git-cvsexportcommit.sh ....................... skipped: skipping git cvsexportcommit tests, cvs not found
t9400-git-cvsserver-server.sh ...................... skipped: skipping git-cvsserver tests, cvs not found
t9401-git-cvsserver-crlf.sh ........................ skipped: skipping git-cvsserver tests, cvs not found
t9402-git-cvsserver-refs.sh ........................ skipped: skipping git-cvsserver tests, cvs not found
t7502-commit-porcelain.sh .......................... ok
t7408-submodule-reference.sh ....................... ok
t9601-cvsimport-vendor-branch.sh ................... skipped: skipping cvsimport tests, cvs not found
t9600-cvsimport.sh ................................. skipped: skipping cvsimport tests, cvs not found
t9500-gitweb-standalone-no-errors.sh ............... skipped: skipping gitweb tests, CGI & CGI::Util & CGI::Carp modules not available
t9502-gitweb-standalone-parse-output.sh ............ skipped: skipping gitweb tests, CGI & CGI::Util & CGI::Carp modules not available
t9602-cvsimport-branches-tags.sh ................... skipped: skipping cvsimport tests, cvs not found
t9801-git-p4-branch.sh ............................. skipped: skipping git p4 tests; no p4 or p4d
t9603-cvsimport-patchsets.sh ....................... skipped: skipping cvsimport tests, cvs not found
t9800-git-p4-basic.sh .............................. skipped: skipping git p4 tests; no p4 or p4d
t9501-gitweb-standalone-http-status.sh ............. skipped: skipping gitweb tests, CGI & CGI::Util & CGI::Carp modules not available
t9802-git-p4-filetype.sh ........................... skipped: skipping git p4 tests; no p4 or p4d
t9604-cvsimport-timestamps.sh ...................... skipped: skipping cvsimport tests, cvs not found
t7700-repack.sh .................................... ok
t9803-git-p4-shell-metachars.sh .................... skipped: skipping git p4 tests; no p4 or p4d
t9804-git-p4-label.sh .............................. skipped: skipping git p4 tests; no p4 or p4d
t9806-git-p4-options.sh ............................ skipped: skipping git p4 tests; no p4 or p4d
t9805-git-p4-skip-submit-edit.sh ................... skipped: skipping git p4 tests; no p4 or p4d
t9807-git-p4-submit.sh ............................. skipped: skipping git p4 tests; no p4 or p4d
t9808-git-p4-chdir.sh .............................. skipped: skipping git p4 tests; no p4 or p4d
t9810-git-p4-rcs.sh ................................ skipped: skipping git p4 tests; no p4 or p4d
t9811-git-p4-label-import.sh ....................... skipped: skipping git p4 tests; no p4 or p4d
t9809-git-p4-client-view.sh ........................ skipped: skipping git p4 tests; no p4 or p4d
t9812-git-p4-wildcards.sh .......................... skipped: skipping git p4 tests; no p4 or p4d
t9813-git-p4-preserve-users.sh ..................... skipped: skipping git p4 tests; no p4 or p4d
t7602-merge-octopus-many.sh ........................ ok
t9814-git-p4-rename.sh ............................. skipped: skipping git p4 tests; no p4 or p4d
t9815-git-p4-submit-fail.sh ........................ skipped: skipping git p4 tests; no p4 or p4d
t9816-git-p4-locked.sh ............................. skipped: skipping git p4 tests; no p4 or p4d
t9817-git-p4-exclude.sh ............................ skipped: skipping git p4 tests; no p4 or p4d
t9819-git-p4-case-folding.sh ....................... skipped: skipping git p4 tests; no p4 or p4d
t9820-git-p4-editor-handling.sh .................... skipped: skipping git p4 tests; no p4 or p4d
t9818-git-p4-block.sh .............................. skipped: skipping git p4 tests; no p4 or p4d
t9821-git-p4-path-variations.sh .................... skipped: skipping git p4 tests; no p4 or p4d
t9825-git-p4-handle-utf16-without-bom.sh ........... skipped: skipping git p4 tests; no p4 or p4d
t9822-git-p4-path-encoding.sh ...................... skipped: skipping git p4 tests; no p4 or p4d
t9824-git-p4-git-lfs.sh ............................ skipped: skipping git p4 tests; no p4 or p4d
t9823-git-p4-mock-lfs.sh ........................... skipped: skipping git p4 tests; no p4 or p4d
t9827-git-p4-change-filetype.sh .................... skipped: skipping git p4 tests; no p4 or p4d
t9826-git-p4-keep-empty-commits.sh ................. skipped: skipping git p4 tests; no p4 or p4d
t9828-git-p4-map-user.sh ........................... skipped: skipping git p4 tests; no p4 or p4d
t9829-git-p4-jobs.sh ............................... skipped: skipping git p4 tests; no p4 or p4d
t9830-git-p4-symlink-dir.sh ........................ skipped: skipping git p4 tests; no p4 or p4d
t9832-unshelve.sh .................................. skipped: skipping git p4 tests; no p4 or p4d
t9831-git-p4-triggers.sh ........................... skipped: skipping git p4 tests; no p4 or p4d
t9833-errors.sh .................................... skipped: skipping git p4 tests; no p4 or p4d
t9834-git-p4-file-dir-bug.sh ....................... skipped: skipping git p4 tests; no p4 or p4d
===(   20689;43  763/?  62/?  30/?  62/?  1586/?  6/?  254/?  11... )===/build/git-2.35.2/t/../contrib/completion/git-completion.bash: line 405: compgen: command not found
t9351-fast-export-anonymize.sh ..................... ok
t7004-tag.sh ....................................... ok
t9700-perl-git.sh .................................. ok
t9302-fast-import-unpack-limit.sh .................. ok
t6300-for-each-ref.sh .............................. ok
t9901-git-web--browse.sh ........................... ok
t9304-fast-import-marks.sh ......................... ok
t8014-blame-ignore-fuzzy.sh ........................ ok
t6041-bisect-submodule.sh .......................... ok
t9303-fast-import-compression.sh ................... ok
t8001-annotate.sh .................................. ok
t7512-status-help.sh ............................... ok
t7900-maintenance.sh ............................... ok
t7816-grep-binary-pattern.sh ....................... ok
t7814-grep-recurse-submodules.sh ................... ok
t8002-blame.sh ..................................... ok
t8012-blame-colors.sh .............................. ok
t7601-merge-pull-config.sh ......................... ok
t1013-read-tree-submodule.sh ....................... ok
t7519-status-fsmonitor.sh .......................... ok
t9350-fast-export.sh ............................... ok
t3305-notes-fanout.sh .............................. ok
t9903-bash-prompt.sh ............................... ok
t7407-submodule-foreach.sh ......................... ok
t7600-merge.sh ..................................... ok
t2013-checkout-submodule.sh ........................ ok
t3070-wildmatch.sh ................................. ok
t5500-fetch-pack.sh ................................ ok
t7810-grep.sh ...................................... ok
t7508-status.sh .................................... ok
t9300-fast-import.sh ............................... ok
t7800-difftool.sh .................................. ok
t6423-merge-rename-directories.sh .................. ok
t1092-sparse-checkout-compatibility.sh ............. ok
t9301-fast-import-notes.sh ......................... ok
t7063-status-untracked-cache.sh .................... ok
t6030-bisect-porcelain.sh .......................... ok
t5516-fetch-push.sh ................................ ok
t9902-completion.sh ................................ ok
t5510-fetch.sh ..................................... ok
t7003-filter-branch.sh ............................. ok
t7406-submodule-update.sh .......................... ok
t6438-submodule-directory-file-conflicts.sh ........ ok
t7400-submodule-basic.sh ........................... ok
t5572-pull-submodule.sh ............................ ok
t0027-auto-crlf.sh ................................. ok
t7112-reset-submodule.sh ........................... ok
t7610-mergetool.sh ................................. ok
t9001-send-email.sh ................................ ok

Test Summary Report
-------------------
t0050-filesystem.sh                              (Wstat: 0 Tests: 11 Failed: 0)
  TODO passed:   9-10
t3910-mac-os-precompose.sh                       (Wstat: 256 Tests: 25 Failed: 10)
  Failed tests:  1, 4, 6, 8, 11-16
  TODO passed:   23
  Non-zero exit status: 1
t0021-conversion.sh                              (Wstat: 256 Tests: 41 Failed: 1)
  Failed test:  31
  Non-zero exit status: 1
Files=940, Tests=23729, 87 wallclock secs (17.59 usr  5.07 sys + 671.37 cusr 2272.13 csys = 2966.16 CPU)
Result: FAIL
make[1]: *** [Makefile:53: prove] Error 1
make[1]: Leaving directory '/build/git-2.35.2/t'
make: *** [Makefile:2937: test] Error 2
</pre>
