From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: Fix wrong shell for cross compiled package
Date: Sun, 24 Oct 2021 15:17:55 +0000
Message-ID: <141959.c950343103@nixpkgs.nixlore.dev>
In-Reply-To: <141959@nixpkgs.nixlore.dev>
References: <141959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141959#issuecomment-950343103
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats weird, git and gitMinimal both build for me
`nix build ".#pkgsCross.aarch64-multiplatform.gitMinimal"`

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/6355mwilgi81xg2cyjrvb12p0hd9mf9i-git-2.33.1.tar.xz
source root is git-2.33.1
setting SOURCE_DATE_EPOCH to timestamp 1634074030 of file git-2.33.1/zlib.c
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/j6vpikcvv4ry0pwalvpz1m65k2wckavl-docbook2texi.patch
patching file Documentation/Makefile
Hunk #1 succeeded at 152 (offset 20 lines).
applying patch /nix/store/xprdd33cnqprwk19lxi57h907fz7xic2-git-sh-i18n.patch
patching file git-sh-i18n.sh
Hunk #1 succeeded at 23 (offset -3 lines).
Hunk #2 succeeded at 40 (offset -3 lines).
applying patch /nix/store/963sllv2zqz41z4c131cxvhdfaf2ci3a-ssh-path.patch
patching file connect.c
Hunk #1 succeeded at 1315 (offset 132 lines).
patching file git-gui/lib/remote_add.tcl
applying patch /nix/store/khf1qm2gppz8lb45lx2kp91xknmrcrl1-git-send-email-honor-PATH.patch
patching file Documentation/git-send-email.txt
patching file git-send-email.perl
applying patch /nix/store/559ajlir5yfj4rbs7165piq57h9ir5pd-installCheck-path.patch
patching file t/test-lib.sh
Hunk #1 succeeded at 1316 (offset 89 lines).
patching script interpreter paths in t/aggregate-results.sh t/annotate-tests.sh t/lib-bash.sh t/lib-bitmap.sh t/lib-bundle.sh t/lib-credential.sh t/lib-cvs.sh t/lib-diff-alternative.sh t/lib-diff.sh t/lib-encoding.sh t/lib-gettext.sh t/lib-git-daemon.sh t/lib-git-p4.sh t/lib-git-svn.sh t/lib-gitweb.sh t/lib-gpg.sh t/lib-httpd.sh t/lib-log-graph.sh t/lib-merge.sh t/lib-pack.sh t/lib-pager.sh t/lib-parallel-checkout.sh t/lib-patch-mode.sh t/lib-proto-disable.sh t/lib-read-tree-m-3way.sh t/lib-read-tree.sh t/lib-rebase.sh t/lib-submodule-update.sh t/lib-t6000.sh t/lib-terminal.sh t/t0000-basic.sh t/t0001-init.sh t/t0002-gitfile.sh t/t0003-attributes.sh t/t0004-unwritable.sh t/t0005-signals.sh t/t0006-date.sh t/t0007-git-var.sh t/t0008-ignores.sh t/t0009-prio-queue.sh t/t0010-racy-git.sh t/t0011-hashmap.sh t/t0012-help.sh t/t0013-sha1dc.sh t/t0014-alias.sh t/t0015-hash.sh t/t0016-oidmap.sh t/t0017-env-helper.sh t/t0018-advice.sh t/t0019-json-writer.sh t/t0020-crlf.sh t/t0021-conversion.sh t/t0022-crlf-rename.sh t/t0023-crlf-am.sh t/t0024-crlf-archive.sh t/t0025-crlf-renormalize.sh t/t0026-eol-config.sh t/t0027-auto-crlf.sh t/t0028-working-tree-encoding.sh t/t0029-core-unsetenvvars.sh t/t0030-stripspace.sh t/t0040-parse-options.sh t/t0041-usage.sh t/t0050-filesystem.sh t/t0051-windows-named-pipe.sh t/t0052-simple-ipc.sh t/t0055-beyond-symlinks.sh t/t0056-git-C.sh t/t0060-path-utils.sh t/t0061-run-command.sh t/t0062-revision-walking.sh t/t0063-string-list.sh t/t0064-oid-array.sh t/t0065-strcmp-offset.sh t/t0066-dir-iterator.sh t/t0067-parse_pathspec_file.sh t/t0068-for-each-repo.sh t/t0069-oidtree.sh t/t0070-fundamental.sh t/t0090-cache-tree.sh t/t0091-bugreport.sh t/t0095-bloom.sh t/t0100-previous.sh t/t0101-at-syntax.sh t/t0110-urlmatch-normalization.sh t/t0200-gettext-basic.sh t/t0201-gettext-fallbacks.sh t/t0202-gettext-perl.sh t/t0203-gettext-setlocale-sanity.sh t/t0204-gettext-reencode-sanity.sh t/t0210-trace2-normal.sh t/t0211-trace2-perf.sh t/t0212-trace2-event.sh t/t0300-credentials.sh t/t0301-credential-cache.sh t/t0302-credential-store.sh t/t0303-credential-external.sh t/t0410-partial-clone.sh t/t0500-progress-display.sh t/t1000-read-tree-m-3way.sh t/t1001-read-tree-m-2way.sh t/t1002-read-tree-m-u-2way.sh t/t1003-read-tree-prefix.sh t/t1004-read-tree-m-u-wf.sh t/t1005-read-tree-reset.sh t/t1006-cat-file.sh t/t1007-hash-object.sh t/t1008-read-tree-overlay.sh t/t1009-read-tree-new-index.sh t/t1010-mktree.sh t/t1011-read-tree-sparse-checkout.sh t/t1012-read-tree-df.sh t/t1013-read-tree-submodule.sh t/t1014-read-tree-confusing.sh t/t1015-read-index-unmerged.sh t/t1020-subdirectory.sh t/t1021-rerere-in-workdir.sh t/t1022-read-tree-partial-clone.sh t/t1050-large.sh t/t1051-large-conversion.sh t/t1060-object-corruption.sh t/t1090-sparse-checkout-scope.sh t/t1091-sparse-checkout-builtin.sh t/t1092-sparse-checkout-compatibility.sh t/t1100-commit-tree-options.sh t/t1300-config.sh t/t1301-shared-repo.sh t/t1302-repo-version.sh t/t1303-wacky-config.sh t/t1304-default-acl.sh t/t1305-config-include.sh t/t1306-xdg-files.sh t/t1307-config-blob.sh t/t1308-config-set.sh t/t1309-early-config.sh t/t1310-config-default.sh t/t1350-config-hooks-path.sh t/t1400-update-ref.sh t/t1401-symbolic-ref.sh t/t1402-check-ref-format.sh t/t1403-show-ref.sh t/t1404-update-ref-errors.sh t/t1405-main-ref-store.sh t/t1406-submodule-ref-store.sh t/t1407-worktree-ref-store.sh t/t1408-packed-refs.sh t/t1409-avoid-packing-refs.sh t/t1410-reflog.sh t/t1411-reflog-show.sh t/t1412-reflog-loop.sh t/t1413-reflog-detach.sh t/t1414-reflog-walk.sh t/t1415-worktree-refs.sh t/t1416-ref-transaction-hooks.sh t/t1420-lost-found.sh t/t1430-bad-ref-name.sh t/t1450-fsck.sh t/t1500-rev-parse.sh t/t1501-work-tree.sh t/t1502-rev-parse-parseopt.sh t/t1503-rev-parse-verify.sh t/t1504-ceiling-dirs.sh t/t1505-rev-parse-last.sh t/t1506-rev-parse-diagnosis.sh t/t1507-rev-parse-upstream.sh t/t1508-at-combinations.sh t/t1509-root-work-tree.sh t/t1510-repo-setup.sh t/t1511-rev-parse-caret.sh t/t1512-rev-parse-disambiguation.sh t/t1513-rev-parse-prefix.sh t/t1514-rev-parse-push.sh t/t1515-rev-parse-outside-repo.sh t/t1600-index.sh t/t1601-index-bogus.sh t/t1700-split-index.sh t/t1701-racy-split-index.sh t/t2000-conflict-when-checking-files-out.sh t/t2002-checkout-cache-u.sh t/t2003-checkout-cache-mkdir.sh t/t2004-checkout-cache-temp.sh t/t2005-checkout-index-symlinks.sh t/t2006-checkout-index-basic.sh t/t2007-checkout-symlink.sh t/t2008-checkout-subdir.sh t/t2009-checkout-statinfo.sh t/t2010-checkout-ambiguous.sh t/t2011-checkout-invalid-head.sh t/t2012-checkout-last.sh t/t2013-checkout-submodule.sh t/t2014-checkout-switch.sh t/t2015-checkout-unborn.sh t/t2016-checkout-patch.sh t/t2017-checkout-orphan.sh t/t2018-checkout-branch.sh t/t2019-checkout-ambiguous-ref.sh t/t2020-checkout-detach.sh t/t2021-checkout-overwrite.sh t/t2022-checkout-paths.sh t/t2023-checkout-m.sh t/t2024-checkout-dwim.sh t/t2025-checkout-no-overlay.sh t/t2026-checkout-pathspec-file.sh t/t2027-checkout-track.sh t/t2030-unresolve-info.sh t/t2050-git-dir-relative.sh t/t2060-switch.sh t/t2070-restore.sh t/t2071-restore-patch.sh t/t2072-restore-pathspec-file.sh t/t2080-parallel-checkout-basics.sh t/t2081-parallel-checkout-collisions.sh t/t2082-parallel-checkout-attributes.sh t/t2100-update-cache-badpath.sh t/t2101-update-index-reupdate.sh t/t2102-update-index-symlinks.sh t/t2103-update-index-ignore-missing.sh t/t2104-update-index-skip-worktree.sh t/t2105-update-index-gitfile.sh t/t2106-update-index-assume-unchanged.sh t/t2107-update-index-basic.sh t/t2200-add-update.sh t/t2201-add-update-typechange.sh t/t2202-add-addremove.sh t/t2203-add-intent.sh t/t2204-add-ignored.sh t/t2300-cd-to-toplevel.sh t/t2400-worktree-add.sh t/t2401-worktree-prune.sh t/t2402-worktree-list.sh t/t2403-worktree-move.sh t/t2404-worktree-config.sh t/t2405-worktree-submodule.sh t/t2406-worktree-repair.sh t/t3000-ls-files-others.sh t/t3001-ls-files-others-exclude.sh t/t3002-ls-files-dashpath.sh t/t3003-ls-files-exclude.sh t/t3004-ls-files-basic.sh t/t3005-ls-files-relative.sh t/t3006-ls-files-long.sh t/t3007-ls-files-recurse-submodules.sh t/t3008-ls-files-lazy-init-name-hash.sh t/t3009-ls-files-others-nonsubmodule.sh t/t3010-ls-files-killed-modified.sh t/t3011-common-prefixes-and-directory-traversal.sh t/t3012-ls-files-dedup.sh t/t3020-ls-files-error-unmatch.sh t/t3040-subprojects-basic.sh t/t3050-subprojects-fetch.sh t/t3060-ls-files-with-tree.sh t/t3070-wildmatch.sh t/t3100-ls-tree-restrict.sh t/t3101-ls-tree-dirname.sh t/t3102-ls-tree-wildcards.sh t/t3103-ls-tree-misc.sh t/t3200-branch.sh t/t3201-branch-contains.sh t/t3202-show-branch.sh t/t3203-branch-output.sh t/t3204-branch-name-interpretation.sh t/t3205-branch-color.sh t/t3206-range-diff.sh t/t3210-pack-refs.sh t/t3211-peel-ref.sh t/t3300-funny-names.sh t/t3301-notes.sh t/t3302-notes-index-expensive.sh t/t3303-notes-subtrees.sh t/t3304-notes-mixed.sh t/t3305-notes-fanout.sh t/t3306-notes-prune.sh t/t3307-notes-man.sh t/t3308-notes-merge.sh t/t3309-notes-merge-auto-resolve.sh t/t3310-notes-merge-manual-resolve.sh t/t3311-notes-merge-fanout.sh t/t3320-notes-merge-worktrees.sh t/t3400-rebase.sh t/t3401-rebase-and-am-rename.sh t/t3402-rebase-merge.sh t/t3403-rebase-skip.sh t/t3404-rebase-interactive.sh t/t3405-rebase-malformed.sh t/t3406-rebase-message.sh t/t3407-rebase-abort.sh t/t3408-rebase-multi-line.sh t/t3409-rebase-preserve-merges.sh t/t3410-rebase-preserve-dropped-merges.sh t/t3411-rebase-preserve-around-merges.sh t/t3412-rebase-root.sh t/t3413-rebase-hook.sh t/t3414-rebase-preserve-onto.sh t/t3415-rebase-autosquash.sh t/t3416-rebase-onto-threedots.sh t/t3417-rebase-whitespace-fix.sh t/t3418-rebase-continue.sh t/t3419-rebase-patch-id.sh t/t3420-rebase-autostash.sh t/t3421-rebase-topology-linear.sh t/t3422-rebase-incompatible-options.sh t/t3423-rebase-reword.sh t/t3424-rebase-empty.sh t/t3425-rebase-topology-merges.sh t/t3426-rebase-submodule.sh t/t3427-rebase-subtree.sh t/t3428-rebase-signoff.sh t/t3429-rebase-edit-todo.sh t/t3430-rebase-merges.sh t/t3431-rebase-fork-point.sh t/t3432-rebase-fast-forward.sh t/t3433-rebase-across-mode-change.sh t/t3434-rebase-i18n.sh t/t3435-rebase-gpg-sign.sh t/t3436-rebase-more-options.sh t/t3437-rebase-fixup-options.sh t/t3500-cherry.sh t/t3501-revert-cherry-pick.sh t/t3502-cherry-pick-merge.sh t/t3503-cherry-pick-root.sh t/t3504-cherry-pick-rerere.sh t/t3505-cherry-pick-empty.sh t/t3506-cherry-pick-ff.sh t/t3507-cherry-pick-conflict.sh t/t3508-cherry-pick-many-commits.sh t/t3509-cherry-pick-merge-df.sh t/t3510-cherry-pick-sequence.sh t/t3511-cherry-pick-x.sh t/t3512-cherry-pick-submodule.sh t/t3513-revert-submodule.sh t/t3514-cherry-pick-revert-gpg.sh t/t3600-rm.sh t/t3601-rm-pathspec-file.sh t/t3602-rm-sparse-checkout.sh t/t3700-add.sh t/t3701-add-interactive.sh t/t3702-add-edit.sh t/t3703-add-magic-pathspec.sh t/t3704-add-pathspec-file.sh t/t3705-add-sparse-checkout.sh t/t3800-mktag.sh t/t3900-i18n-commit.sh t/t3901-i18n-patch.sh t/t3902-quoted.sh t/t3903-stash.sh t/t3904-stash-patch.sh t/t3905-stash-include-untracked.sh t/t3906-stash-submodule.sh t/t3907-stash-show-config.sh t/t3908-stash-in-worktree.sh t/t3909-stash-pathspec-file.sh t/t3910-mac-os-precompose.sh t/t3920-crlf-messages.sh t/t4000-diff-format.sh t/t4001-diff-rename.sh t/t4002-diff-basic.sh t/t4003-diff-rename-1.sh t/t4004-diff-rename-symlink.sh t/t4005-diff-rename-2.sh t/t4006-diff-mode.sh t/t4007-rename-3.sh t/t4008-diff-break-rewrite.sh t/t4009-diff-rename-4.sh t/t4010-diff-pathspec.sh t/t4011-diff-symlink.sh t/t4012-diff-binary.sh t/t4013-diff-various.sh t/t4014-format-patch.sh t/t4015-diff-whitespace.sh t/t4016-diff-quote.sh t/t4017-diff-retval.sh t/t4018-diff-funcname.sh t/t4019-diff-wserror.sh t/t4020-diff-external.sh t/t4021-format-patch-numbered.sh t/t4022-diff-rewrite.sh t/t4023-diff-rename-typechange.sh t/t4024-diff-optimize-common.sh t/t4025-hunk-header.sh t/t4026-color.sh t/t4027-diff-submodule.sh t/t4028-format-patch-mime-headers.sh t/t4029-diff-trailing-space.sh t/t4030-diff-textconv.sh t/t4031-diff-rewrite-binary.sh t/t4032-diff-inter-hunk-context.sh t/t4033-diff-patience.sh t/t4034-diff-words.sh t/t4035-diff-quiet.sh t/t4036-format-patch-signer-mime.sh t/t4037-diff-r-t-dirs.sh t/t4038-diff-combined.sh t/t4039-diff-assume-unchanged.sh t/t4040-whitespace-status.sh t/t4041-diff-submodule-option.sh t/t4042-diff-textconv-caching.sh t/t4043-diff-rename-binary.sh t/t4044-diff-index-unique-abbrev.sh t/t4045-diff-relative.sh t/t4046-diff-unmerged.sh t/t4047-diff-dirstat.sh t/t4048-diff-combined-binary.sh t/t4049-diff-stat-count.sh t/t4050-diff-histogram.sh t/t4051-diff-function-context.sh t/t4052-stat-output.sh t/t4053-diff-no-index.sh t/t4054-diff-bogus-tree.sh t/t4055-diff-context.sh t/t4056-diff-order.sh t/t4057-diff-combined-paths.sh t/t4058-diff-duplicates.sh t/t4059-diff-submodule-not-initialized.sh t/t4060-diff-submodule-option-diff-format.sh t/t4061-diff-indent.sh t/t4062-diff-pickaxe.sh t/t4063-diff-blobs.sh t/t4064-diff-oidfind.sh t/t4065-diff-anchored.sh t/t4066-diff-emit-delay.sh t/t4067-diff-partial-clone.sh t/t4068-diff-symmetric-merge-base.sh t/t4100-apply-stat.sh t/t4101-apply-nonl.sh t/t4102-apply-rename.sh t/t4103-apply-binary.sh t/t4104-apply-boundary.sh t/t4105-apply-fuzz.sh t/t4106-apply-stdin.sh t/t4107-apply-ignore-whitespace.sh t/t4108-apply-threeway.sh t/t4109-apply-multifrag.sh t/t4110-apply-scan.sh t/t4111-apply-subdir.sh t/t4112-apply-renames.sh t/t4113-apply-ending.sh t/t4114-apply-typechange.sh t/t4115-apply-symlink.sh t/t4116-apply-reverse.sh t/t4117-apply-reject.sh t/t4118-apply-empty-context.sh t/t4119-apply-config.sh t/t4120-apply-popt.sh t/t4121-apply-diffs.sh t/t4122-apply-symlink-inside.sh t/t4123-apply-shrink.sh t/t4124-apply-ws-rule.sh t/t4125-apply-ws-fuzz.sh t/t4126-apply-empty.sh t/t4127-apply-same-fn.sh t/t4128-apply-root.sh t/t4129-apply-samemode.sh t/t4130-apply-criss-cross-rename.sh t/t4131-apply-fake-ancestor.sh t/t4132-apply-removal.sh t/t4133-apply-filenames.sh t/t4134-apply-submodule.sh t/t4135-apply-weird-filenames.sh t/t4136-apply-check.sh t/t4137-apply-submodule.sh t/t4138-apply-ws-expansion.sh t/t4139-apply-escape.sh t/t4140-apply-ita.sh t/t4150-am.sh t/t4151-am-abort.sh t/t4152-am-subjects.sh t/t4153-am-resume-override-opts.sh t/t4200-rerere.sh t/t4201-shortlog.sh t/t4202-log.sh t/t4203-mailmap.sh t/t4204-patch-id.sh t/t4205-log-pretty-formats.sh t/t4206-log-follow-harder-copies.sh t/t4207-log-decoration-colors.sh t/t4208-log-magic-pathspec.sh t/t4209-log-pickaxe.sh t/t4210-log-i18n.sh t/t4211-line-log.sh t/t4212-log-corrupt.sh t/t4213-log-tabexpand.sh t/t4214-log-graph-octopus.sh t/t4215-log-skewed-merges.sh t/t4216-log-bloom.sh t/t4252-am-options.sh t/t4253-am-keep-cr-dos.sh t/t4254-am-corrupt.sh t/t4255-am-submodule.sh t/t4256-am-format-flowed.sh t/t4257-am-interactive.sh t/t4258-am-quoted-cr.sh t/t4300-merge-tree.sh t/t5000-tar-tree.sh t/t5001-archive-attr.sh t/t5002-archive-attr-pattern.sh t/t5003-archive-zip.sh t/t5004-archive-corner-cases.sh t/t5100-mailinfo.sh t/t5150-request-pull.sh t/t5200-update-server-info.sh t/t5300-pack-object.sh t/t5301-sliding-window.sh t/t5302-pack-index.sh t/t5303-pack-corruption-resilience.sh t/t5304-prune.sh t/t5305-include-tag.sh t/t5306-pack-nobase.sh t/t5307-pack-missing-commit.sh t/t5308-pack-detect-duplicates.sh t/t5309-pack-delta-cycles.sh t/t5310-pack-bitmaps.sh t/t5311-pack-bitmaps-shallow.sh t/t5312-prune-corruption.sh t/t5313-pack-bounds-checks.sh t/t5314-pack-cycle-detection.sh t/t5315-pack-objects-compression.sh t/t5316-pack-delta-depth.sh t/t5317-pack-objects-filter-objects.sh t/t5318-commit-graph.sh t/t5319-multi-pack-index.sh t/t5320-delta-islands.sh t/t5321-pack-large-objects.sh t/t5322-pack-objects-sparse.sh t/t5323-pack-redundant.sh t/t5324-split-commit-graph.sh t/t5325-reverse-index.sh t/t5400-send-pack.sh t/t5401-update-hooks.sh t/t5402-post-merge-hook.sh t/t5403-post-checkout-hook.sh t/t5404-tracking-branches.sh t/t5405-send-pack-rewind.sh t/t5406-remote-rejects.sh t/t5407-post-rewrite-hook.sh t/t5408-send-pack-stdin.sh t/t5409-colorize-remote-messages.sh t/t5410-receive-pack-alternates.sh t/t5411-proc-receive-hook.sh t/t5500-fetch-pack.sh t/t5501-fetch-push-alternates.sh t/t5502-quickfetch.sh t/t5503-tagfollow.sh t/t5504-fetch-receive-strict.sh t/t5505-remote.sh t/t5506-remote-groups.sh t/t5507-remote-environment.sh t/t5509-fetch-push-namespaces.sh t/t5510-fetch.sh t/t5511-refspec.sh t/t5512-ls-remote.sh t/t5513-fetch-track.sh t/t5514-fetch-multiple.sh t/t5515-fetch-merge-logic.sh t/t5516-fetch-push.sh t/t5517-push-mirror.sh t/t5518-fetch-exit-status.sh t/t5519-push-alternates.sh t/t5520-pull.sh t/t5521-pull-options.sh t/t5522-pull-symlink.sh t/t5523-push-upstream.sh t/t5524-pull-msg.sh t/t5525-fetch-tagopt.sh t/t5526-fetch-submodules.sh t/t5527-fetch-odd-refs.sh t/t5528-push-default.sh t/t5529-push-errors.sh t/t5530-upload-pack-error.sh t/t5531-deep-submodule-push.sh t/t5532-fetch-proxy.sh t/t5533-push-cas.sh t/t5534-push-signed.sh t/t5535-fetch-push-symref.sh t/t5536-fetch-conflicts.sh t/t5537-fetch-shallow.sh t/t5538-push-shallow.sh t/t5539-fetch-http-shallow.sh t/t5540-http-push-webdav.sh t/t5541-http-push-smart.sh t/t5542-push-http-shallow.sh t/t5543-atomic-push.sh t/t5544-pack-objects-hook.sh t/t5545-push-options.sh t/t5546-receive-limits.sh t/t5547-push-quarantine.sh t/t5548-push-porcelain.sh t/t5549-fetch-push-http.sh t/t5550-http-fetch-dumb.sh t/t5551-http-fetch-smart.sh t/t5552-skipping-fetch-negotiator.sh t/t5553-set-upstream.sh t/t5554-noop-fetch-negotiator.sh t/t5560-http-backend-noserver.sh t/t5561-http-backend.sh t/t5562-http-backend-content-length.sh t/t5570-git-daemon.sh t/t5571-pre-push-hook.sh t/t5572-pull-submodule.sh t/t5573-pull-verify-signatures.sh t/t5580-unc-paths.sh t/t5581-http-curl-verbose.sh t/t5582-fetch-negative-refspec.sh t/t5600-clone-fail-cleanup.sh t/t5601-clone.sh t/t5602-clone-remote-exec.sh t/t5603-clone-dirname.sh t/t5604-clone-reference.sh t/t5605-clone-local.sh t/t5606-clone-options.sh t/t5607-clone-bundle.sh t/t5608-clone-2gb.sh t/t5609-clone-branch.sh t/t5610-clone-detached.sh t/t5611-clone-config.sh t/t5612-clone-refspec.sh t/t5613-info-alternate.sh t/t5614-clone-submodules-shallow.sh t/t5615-alternate-env.sh t/t5616-partial-clone.sh t/t5617-clone-submodules-remote.sh t/t5618-alternate-refs.sh t/t5700-protocol-v1.sh t/t5701-git-serve.sh t/t5702-protocol-v2.sh t/t5703-upload-pack-ref-in-want.sh t/t5704-protocol-violations.sh t/t5705-session-id-in-capabilities.sh t/t5801-remote-helpers.sh t/t5802-connect-helper.sh t/t5810-proto-disable-local.sh t/t5811-proto-disable-git.sh t/t5812-proto-disable-http.sh t/t5813-proto-disable-ssh.sh t/t5814-proto-disable-ext.sh t/t5815-submodule-protos.sh t/t5900-repo-selection.sh t/t6000-rev-list-misc.sh t/t6001-rev-list-graft.sh t/t6002-rev-list-bisect.sh t/t6003-rev-list-topo-order.sh t/t6004-rev-list-path-optim.sh t/t6005-rev-list-count.sh t/t6006-rev-list-format.sh t/t6007-rev-list-cherry-pick-file.sh t/t6008-rev-list-submodule.sh t/t6009-rev-list-parent.sh t/t6010-merge-base.sh t/t6011-rev-list-with-bad-commit.sh t/t6012-rev-list-simplify.sh t/t6013-rev-list-reverse-parents.sh t/t6014-rev-list-all.sh t/t6016-rev-list-graph-simplify-history.sh t/t6017-rev-list-stdin.sh t/t6018-rev-list-glob.sh t/t6019-rev-list-ancestry-path.sh t/t6020-bundle-misc.sh t/t6030-bisect-porcelain.sh t/t6040-tracking-info.sh t/t6041-bisect-submodule.sh t/t6050-replace.sh t/t6060-merge-index.sh t/t6100-rev-list-in-order.sh t/t6101-rev-parse-parents.sh t/t6102-rev-list-unexpected-objects.sh t/t6110-rev-list-sparse.sh t/t6111-rev-list-treesame.sh t/t6112-rev-list-filters-objects.sh t/t6113-rev-list-bitmap-filters.sh t/t6114-keep-packs.sh t/t6115-rev-list-du.sh t/t6120-describe.sh t/t6130-pathspec-noglob.sh t/t6131-pathspec-icase.sh t/t6132-pathspec-exclude.sh t/t6133-pathspec-rev-dwim.sh t/t6134-pathspec-in-submodule.sh t/t6135-pathspec-with-attrs.sh t/t6136-pathspec-in-bare.sh t/t6200-fmt-merge-msg.sh t/t6300-for-each-ref.sh t/t6301-for-each-ref-errors.sh t/t6302-for-each-ref-filter.sh t/t6400-merge-df.sh t/t6401-merge-criss-cross.sh t/t6402-merge-rename.sh t/t6403-merge-file.sh t/t6404-recursive-merge.sh t/t6405-merge-symlinks.sh t/t6406-merge-attr.sh t/t6407-merge-binary.sh t/t6408-merge-up-to-date.sh t/t6409-merge-subtree.sh t/t6411-merge-filemode.sh t/t6412-merge-large-rename.sh t/t6413-merge-crlf.sh t/t6414-merge-rename-nocruft.sh t/t6415-merge-dir-to-symlink.sh t/t6416-recursive-corner-cases.sh t/t6417-merge-ours-theirs.sh t/t6418-merge-text-auto.sh t/t6419-merge-ignorecase.sh t/t6421-merge-partial-clone.sh t/t6422-merge-rename-corner-cases.sh t/t6423-merge-rename-directories.sh t/t6424-merge-unrelated-index-changes.sh t/t6425-merge-rename-delete.sh t/t6426-merge-skip-unneeded-updates.sh t/t6427-diff3-conflict-markers.sh t/t6428-merge-conflicts-sparse.sh t/t6429-merge-sequence-rename-caching.sh t/t6430-merge-recursive.sh t/t6431-merge-criscross.sh t/t6432-merge-recursive-space-options.sh t/t6433-merge-toplevel.sh t/t6434-merge-recursive-rename-options.sh t/t6435-merge-sparse.sh t/t6436-merge-overwrite.sh t/t6437-submodule-merge.sh t/t6438-submodule-directory-file-conflicts.sh t/t6439-merge-co-error-msgs.sh t/t6500-gc.sh t/t6501-freshen-objects.sh t/t6600-test-reach.sh t/t7001-mv.sh t/t7003-filter-branch.sh t/t7004-tag.sh t/t7005-editor.sh t/t7006-pager.sh t/t7007-show.sh t/t7008-filter-branch-null-sha1.sh t/t7010-setup.sh t/t7011-skip-worktree-reading.sh t/t7012-skip-worktree-writing.sh t/t7030-verify-tag.sh t/t7060-wtstatus.sh t/t7061-wtstatus-ignore.sh t/t7062-wtstatus-ignorecase.sh t/t7063-status-untracked-cache.sh t/t7064-wtstatus-pv2.sh t/t7101-reset-empty-subdirs.sh t/t7102-reset.sh t/t7103-reset-bare.sh t/t7104-reset-hard.sh t/t7105-reset-patch.sh t/t7106-reset-unborn-branch.sh t/t7107-reset-pathspec-file.sh t/t7110-reset-merge.sh t/t7111-reset-table.sh t/t7112-reset-submodule.sh t/t7113-post-index-change-hook.sh t/t7201-co.sh t/t7300-clean.sh t/t7301-clean-interactive.sh t/t7400-submodule-basic.sh t/t7401-submodule-summary.sh t/t7402-submodule-rebase.sh t/t7403-submodule-sync.sh t/t7406-submodule-update.sh t/t7407-submodule-foreach.sh t/t7408-submodule-reference.sh t/t7409-submodule-detached-work-tree.sh t/t7411-submodule-config.sh t/t7412-submodule-absorbgitdirs.sh t/t7413-submodule-is-active.sh t/t7414-submodule-mistakes.sh t/t7416-submodule-dash-url.sh t/t7417-submodule-path-url.sh t/t7418-submodule-sparse-gitmodules.sh t/t7419-submodule-set-branch.sh t/t7420-submodule-set-url.sh t/t7421-submodule-summary-add.sh t/t7450-bad-git-dotfiles.sh t/t7500-commit-template-squash-signoff.sh t/t7501-commit-basic-functionality.sh t/t7502-commit-porcelain.sh t/t7503-pre-commit-and-pre-merge-commit-hooks.sh t/t7504-commit-msg-hook.sh t/t7505-prepare-commit-msg-hook.sh t/t7506-status-submodule.sh t/t7507-commit-verbose.sh t/t7508-status.sh t/t7509-commit-authorship.sh t/t7510-signed-commit.sh t/t7511-status-index.sh t/t7512-status-help.sh t/t7513-interpret-trailers.sh t/t7514-commit-patch.sh t/t7515-status-symlinks.sh t/t7516-commit-races.sh t/t7517-per-repo-email.sh t/t7518-ident-corner-cases.sh t/t7519-status-fsmonitor.sh t/t7520-ignored-hook-warning.sh t/t7521-ignored-mode.sh t/t7525-status-rename.sh t/t7526-commit-pathspec-file.sh t/t7600-merge.sh t/t7601-merge-pull-config.sh t/t7602-merge-octopus-many.sh t/t7603-merge-reduce-heads.sh t/t7604-merge-custom-message.sh t/t7605-merge-resolve.sh t/t7606-merge-custom.sh t/t7608-merge-messages.sh t/t7610-mergetool.sh t/t7611-merge-abort.sh t/t7612-merge-verify-signatures.sh t/t7614-merge-signoff.sh t/t7700-repack.sh t/t7701-repack-unpack-unreachable.sh t/t7702-repack-cyclic-alternate.sh t/t7703-repack-geometric.sh t/t7800-difftool.sh t/t7810-grep.sh t/t7811-grep-open.sh t/t7812-grep-icase-non-ascii.sh t/t7813-grep-icase-iso.sh t/t7814-grep-recurse-submodules.sh t/t7815-grep-binary.sh t/t7816-grep-binary-pattern.sh t/t7817-grep-sparse-checkout.sh t/t7900-maintenance.sh t/t8001-annotate.sh t/t8002-blame.sh t/t8003-blame-corner-cases.sh t/t8004-blame-with-conflicts.sh t/t8005-blame-i18n.sh t/t8006-blame-textconv.sh t/t8007-cat-file-textconv.sh t/t8008-blame-formats.sh t/t8009-blame-vs-topicbranches.sh t/t8010-cat-file-filters.sh t/t8011-blame-split-file.sh t/t8012-blame-colors.sh t/t8013-blame-ignore-revs.sh t/t8014-blame-ignore-fuzzy.sh t/t9001-send-email.sh t/t9002-column.sh t/t9003-help-autocorrect.sh t/t9004-example.sh t/t9100-git-svn-basic.sh t/t9101-git-svn-props.sh t/t9102-git-svn-deep-rmdir.sh t/t9103-git-svn-tracked-directory-removed.sh t/t9104-git-svn-follow-parent.sh t/t9105-git-svn-commit-diff.sh t/t9106-git-svn-commit-diff-clobber.sh t/t9107-git-svn-migrate.sh t/t9108-git-svn-glob.sh t/t9109-git-svn-multi-glob.sh t/t9110-git-svn-use-svm-props.sh t/t9111-git-svn-use-svnsync-props.sh t/t9112-git-svn-md5less-file.sh t/t9113-git-svn-dcommit-new-file.sh t/t9114-git-svn-dcommit-merge.sh t/t9115-git-svn-dcommit-funky-renames.sh t/t9116-git-svn-log.sh t/t9117-git-svn-init-clone.sh t/t9118-git-svn-funky-branch-names.sh t/t9119-git-svn-info.sh t/t9120-git-svn-clone-with-percent-escapes.sh t/t9121-git-svn-fetch-renamed-dir.sh t/t9122-git-svn-author.sh t/t9123-git-svn-rebuild-with-rewriteroot.sh t/t9124-git-svn-dcommit-auto-props.sh t/t9125-git-svn-multi-glob-branch-names.sh t/t9126-git-svn-follow-deleted-readded-directory.sh t/t9127-git-svn-partial-rebuild.sh t/t9128-git-svn-cmd-branch.sh t/t9129-git-svn-i18n-commitencoding.sh t/t9130-git-svn-authors-file.sh t/t9131-git-svn-empty-symlink.sh t/t9132-git-svn-broken-symlink.sh t/t9133-git-svn-nested-git-repo.sh t/t9134-git-svn-ignore-paths.sh t/t9135-git-svn-moved-branch-empty-file.sh t/t9136-git-svn-recreated-branch-empty-file.sh t/t9137-git-svn-dcommit-clobber-series.sh t/t9138-git-svn-authors-prog.sh t/t9139-git-svn-non-utf8-commitencoding.sh t/t9140-git-svn-reset.sh t/t9141-git-svn-multiple-branches.sh t/t9142-git-svn-shallow-clone.sh t/t9143-git-svn-gc.sh t/t9144-git-svn-old-rev_map.sh t/t9145-git-svn-master-branch.sh t/t9146-git-svn-empty-dirs.sh t/t9147-git-svn-include-paths.sh t/t9148-git-svn-propset.sh t/t9150-svk-mergetickets.sh t/t9151-svn-mergeinfo.sh t/t9152-svn-empty-dirs-after-gc.sh t/t9153-git-svn-rewrite-uuid.sh t/t9154-git-svn-fancy-glob.sh t/t9155-git-svn-fetch-deleted-tag.sh t/t9156-git-svn-fetch-deleted-tag-2.sh t/t9157-git-svn-fetch-merge.sh t/t9158-git-svn-mergeinfo.sh t/t9159-git-svn-no-parent-mergeinfo.sh t/t9160-git-svn-preserve-empty-dirs.sh t/t9161-git-svn-mergeinfo-push.sh t/t9162-git-svn-dcommit-interactive.sh t/t9163-git-svn-reset-clears-caches.sh t/t9164-git-svn-dcommit-concurrent.sh t/t9165-git-svn-fetch-merge-branch-of-branch.sh t/t9166-git-svn-fetch-merge-branch-of-branch2.sh t/t9167-git-svn-cmd-branch-subproject.sh t/t9168-git-svn-partially-globbed-names.sh t/t9169-git-svn-dcommit-crlf.sh t/t9200-git-cvsexportcommit.sh t/t9300-fast-import.sh t/t9301-fast-import-notes.sh t/t9302-fast-import-unpack-limit.sh t/t9303-fast-import-compression.sh t/t9304-fast-import-marks.sh t/t9350-fast-export.sh t/t9351-fast-export-anonymize.sh t/t9400-git-cvsserver-server.sh t/t9401-git-cvsserver-crlf.sh t/t9402-git-cvsserver-refs.sh t/t9500-gitweb-standalone-no-errors.sh t/t9501-gitweb-standalone-http-status.sh t/t9502-gitweb-standalone-parse-output.sh t/t9600-cvsimport.sh t/t9601-cvsimport-vendor-branch.sh t/t9602-cvsimport-branches-tags.sh t/t9603-cvsimport-patchsets.sh t/t9604-cvsimport-timestamps.sh t/t9700-perl-git.sh t/t9800-git-p4-basic.sh t/t9801-git-p4-branch.sh t/t9802-git-p4-filetype.sh t/t9803-git-p4-shell-metachars.sh t/t9804-git-p4-label.sh t/t9805-git-p4-skip-submit-edit.sh t/t9806-git-p4-options.sh t/t9807-git-p4-submit.sh t/t9808-git-p4-chdir.sh t/t9809-git-p4-client-view.sh t/t9810-git-p4-rcs.sh t/t9811-git-p4-label-import.sh t/t9812-git-p4-wildcards.sh t/t9813-git-p4-preserve-users.sh t/t9814-git-p4-rename.sh t/t9815-git-p4-submit-fail.sh t/t9816-git-p4-locked.sh t/t9817-git-p4-exclude.sh t/t9818-git-p4-block.sh t/t9819-git-p4-case-folding.sh t/t9820-git-p4-editor-handling.sh t/t9821-git-p4-path-variations.sh t/t9822-git-p4-path-encoding.sh t/t9823-git-p4-mock-lfs.sh t/t9824-git-p4-git-lfs.sh t/t9825-git-p4-handle-utf16-without-bom.sh t/t9826-git-p4-keep-empty-commits.sh t/t9827-git-p4-change-filetype.sh t/t9828-git-p4-map-user.sh t/t9829-git-p4-jobs.sh t/t9830-git-p4-symlink-dir.sh t/t9831-git-p4-triggers.sh t/t9832-unshelve.sh t/t9833-errors.sh t/t9834-git-p4-file-dir-bug.sh t/t9901-git-web--browse.sh t/t9902-completion.sh t/t9903-bash-prompt.sh t/test-lib-functions.sh t/test-lib.sh
t/aggregate-results.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0000-basic.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0001-init.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0002-gitfile.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0003-attributes.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0004-unwritable.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0005-signals.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0006-date.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0007-git-var.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0008-ignores.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0009-prio-queue.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0010-racy-git.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0011-hashmap.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0012-help.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0013-sha1dc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0014-alias.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0015-hash.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0016-oidmap.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0017-env-helper.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0018-advice.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0019-json-writer.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0020-crlf.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0021-conversion.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0022-crlf-rename.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0023-crlf-am.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0024-crlf-archive.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0025-crlf-renormalize.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0026-eol-config.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0027-auto-crlf.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0028-working-tree-encoding.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0029-core-unsetenvvars.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0030-stripspace.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0040-parse-options.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0041-usage.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0050-filesystem.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0051-windows-named-pipe.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0052-simple-ipc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0055-beyond-symlinks.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0056-git-C.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0060-path-utils.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0061-run-command.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0062-revision-walking.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0063-string-list.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0064-oid-array.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0065-strcmp-offset.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0066-dir-iterator.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0067-parse_pathspec_file.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0068-for-each-repo.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0069-oidtree.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0070-fundamental.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0090-cache-tree.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0091-bugreport.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0095-bloom.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0100-previous.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0101-at-syntax.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0110-urlmatch-normalization.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0200-gettext-basic.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0201-gettext-fallbacks.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0202-gettext-perl.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0203-gettext-setlocale-sanity.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0204-gettext-reencode-sanity.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0210-trace2-normal.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0211-trace2-perf.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0212-trace2-event.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0300-credentials.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0301-credential-cache.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0302-credential-store.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0303-credential-external.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0410-partial-clone.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t0500-progress-display.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1000-read-tree-m-3way.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1001-read-tree-m-2way.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1002-read-tree-m-u-2way.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1003-read-tree-prefix.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1004-read-tree-m-u-wf.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1005-read-tree-reset.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1006-cat-file.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1007-hash-object.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1008-read-tree-overlay.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1009-read-tree-new-index.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1010-mktree.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1011-read-tree-sparse-checkout.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1012-read-tree-df.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1013-read-tree-submodule.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1014-read-tree-confusing.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1015-read-index-unmerged.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1020-subdirectory.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1021-rerere-in-workdir.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1022-read-tree-partial-clone.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1050-large.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1051-large-conversion.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1060-object-corruption.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1090-sparse-checkout-scope.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1091-sparse-checkout-builtin.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1092-sparse-checkout-compatibility.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1100-commit-tree-options.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1300-config.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1301-shared-repo.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1302-repo-version.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1303-wacky-config.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1304-default-acl.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1305-config-include.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1306-xdg-files.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1307-config-blob.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1308-config-set.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1309-early-config.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1310-config-default.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1350-config-hooks-path.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1400-update-ref.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1401-symbolic-ref.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1402-check-ref-format.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1403-show-ref.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1404-update-ref-errors.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1405-main-ref-store.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1406-submodule-ref-store.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1407-worktree-ref-store.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1408-packed-refs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1409-avoid-packing-refs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1410-reflog.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1411-reflog-show.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1412-reflog-loop.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1413-reflog-detach.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1414-reflog-walk.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1415-worktree-refs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1416-ref-transaction-hooks.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1420-lost-found.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1430-bad-ref-name.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1450-fsck.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1500-rev-parse.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1501-work-tree.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1502-rev-parse-parseopt.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1503-rev-parse-verify.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1504-ceiling-dirs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1505-rev-parse-last.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1506-rev-parse-diagnosis.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1507-rev-parse-upstream.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1508-at-combinations.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1509-root-work-tree.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1510-repo-setup.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1511-rev-parse-caret.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1512-rev-parse-disambiguation.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1513-rev-parse-prefix.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1514-rev-parse-push.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1515-rev-parse-outside-repo.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1600-index.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1601-index-bogus.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1700-split-index.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t1701-racy-split-index.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2000-conflict-when-checking-files-out.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2002-checkout-cache-u.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2003-checkout-cache-mkdir.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2004-checkout-cache-temp.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2005-checkout-index-symlinks.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2006-checkout-index-basic.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2007-checkout-symlink.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2008-checkout-subdir.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2009-checkout-statinfo.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2010-checkout-ambiguous.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2011-checkout-invalid-head.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2012-checkout-last.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2013-checkout-submodule.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2014-checkout-switch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2015-checkout-unborn.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2016-checkout-patch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2017-checkout-orphan.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2018-checkout-branch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2019-checkout-ambiguous-ref.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2020-checkout-detach.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2021-checkout-overwrite.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2022-checkout-paths.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2023-checkout-m.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2024-checkout-dwim.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2025-checkout-no-overlay.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2026-checkout-pathspec-file.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2027-checkout-track.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2030-unresolve-info.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2050-git-dir-relative.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2060-switch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2070-restore.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2071-restore-patch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2072-restore-pathspec-file.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2080-parallel-checkout-basics.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2081-parallel-checkout-collisions.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2082-parallel-checkout-attributes.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2100-update-cache-badpath.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2101-update-index-reupdate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2102-update-index-symlinks.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2103-update-index-ignore-missing.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2104-update-index-skip-worktree.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2105-update-index-gitfile.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2106-update-index-assume-unchanged.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2107-update-index-basic.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2200-add-update.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2201-add-update-typechange.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2202-add-addremove.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2203-add-intent.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2204-add-ignored.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2300-cd-to-toplevel.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2400-worktree-add.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2401-worktree-prune.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2402-worktree-list.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2403-worktree-move.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2404-worktree-config.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2405-worktree-submodule.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t2406-worktree-repair.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3000-ls-files-others.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3001-ls-files-others-exclude.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3002-ls-files-dashpath.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3003-ls-files-exclude.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3004-ls-files-basic.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3005-ls-files-relative.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3006-ls-files-long.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3007-ls-files-recurse-submodules.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3008-ls-files-lazy-init-name-hash.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3009-ls-files-others-nonsubmodule.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3010-ls-files-killed-modified.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3011-common-prefixes-and-directory-traversal.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3012-ls-files-dedup.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3020-ls-files-error-unmatch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3040-subprojects-basic.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3050-subprojects-fetch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3060-ls-files-with-tree.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3070-wildmatch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3100-ls-tree-restrict.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3101-ls-tree-dirname.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3102-ls-tree-wildcards.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3103-ls-tree-misc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3200-branch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3201-branch-contains.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3202-show-branch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3203-branch-output.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3204-branch-name-interpretation.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3205-branch-color.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3206-range-diff.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3210-pack-refs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3211-peel-ref.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3300-funny-names.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3301-notes.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3302-notes-index-expensive.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3303-notes-subtrees.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3304-notes-mixed.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3305-notes-fanout.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3306-notes-prune.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3307-notes-man.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3308-notes-merge.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3309-notes-merge-auto-resolve.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3310-notes-merge-manual-resolve.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3311-notes-merge-fanout.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3320-notes-merge-worktrees.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3400-rebase.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3401-rebase-and-am-rename.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3402-rebase-merge.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3403-rebase-skip.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3404-rebase-interactive.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3405-rebase-malformed.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3406-rebase-message.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3407-rebase-abort.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3408-rebase-multi-line.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3409-rebase-preserve-merges.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3410-rebase-preserve-dropped-merges.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3411-rebase-preserve-around-merges.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3412-rebase-root.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3413-rebase-hook.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3414-rebase-preserve-onto.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3415-rebase-autosquash.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3416-rebase-onto-threedots.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3417-rebase-whitespace-fix.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3418-rebase-continue.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3419-rebase-patch-id.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3420-rebase-autostash.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3421-rebase-topology-linear.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3422-rebase-incompatible-options.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3423-rebase-reword.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3424-rebase-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3425-rebase-topology-merges.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3426-rebase-submodule.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3427-rebase-subtree.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3428-rebase-signoff.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3429-rebase-edit-todo.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3430-rebase-merges.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3431-rebase-fork-point.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3432-rebase-fast-forward.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3433-rebase-across-mode-change.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3434-rebase-i18n.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3435-rebase-gpg-sign.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3436-rebase-more-options.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3437-rebase-fixup-options.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3500-cherry.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3501-revert-cherry-pick.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3502-cherry-pick-merge.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3503-cherry-pick-root.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3504-cherry-pick-rerere.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3505-cherry-pick-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3506-cherry-pick-ff.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3507-cherry-pick-conflict.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3508-cherry-pick-many-commits.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3509-cherry-pick-merge-df.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3510-cherry-pick-sequence.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3511-cherry-pick-x.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3512-cherry-pick-submodule.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3513-revert-submodule.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3514-cherry-pick-revert-gpg.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3600-rm.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3601-rm-pathspec-file.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3602-rm-sparse-checkout.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3700-add.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3701-add-interactive.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3702-add-edit.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3703-add-magic-pathspec.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3704-add-pathspec-file.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3705-add-sparse-checkout.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3800-mktag.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3900-i18n-commit.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3901-i18n-patch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3902-quoted.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3903-stash.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3904-stash-patch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3905-stash-include-untracked.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3906-stash-submodule.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3907-stash-show-config.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3908-stash-in-worktree.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3909-stash-pathspec-file.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3910-mac-os-precompose.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t3920-crlf-messages.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4000-diff-format.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4001-diff-rename.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4002-diff-basic.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4003-diff-rename-1.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4004-diff-rename-symlink.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4005-diff-rename-2.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4006-diff-mode.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4007-rename-3.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4008-diff-break-rewrite.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4009-diff-rename-4.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4010-diff-pathspec.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4011-diff-symlink.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4012-diff-binary.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4013-diff-various.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4014-format-patch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4015-diff-whitespace.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4016-diff-quote.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4017-diff-retval.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4018-diff-funcname.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4019-diff-wserror.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4020-diff-external.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4021-format-patch-numbered.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4022-diff-rewrite.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4023-diff-rename-typechange.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4024-diff-optimize-common.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4025-hunk-header.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4026-color.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4027-diff-submodule.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4028-format-patch-mime-headers.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4029-diff-trailing-space.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4030-diff-textconv.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4031-diff-rewrite-binary.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4032-diff-inter-hunk-context.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4033-diff-patience.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4034-diff-words.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4035-diff-quiet.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4036-format-patch-signer-mime.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4037-diff-r-t-dirs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4038-diff-combined.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4039-diff-assume-unchanged.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4040-whitespace-status.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4041-diff-submodule-option.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4042-diff-textconv-caching.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4043-diff-rename-binary.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4044-diff-index-unique-abbrev.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4045-diff-relative.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4046-diff-unmerged.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4047-diff-dirstat.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4048-diff-combined-binary.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4049-diff-stat-count.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4050-diff-histogram.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4051-diff-function-context.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4052-stat-output.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4053-diff-no-index.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4054-diff-bogus-tree.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4055-diff-context.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4056-diff-order.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4057-diff-combined-paths.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4058-diff-duplicates.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4059-diff-submodule-not-initialized.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4060-diff-submodule-option-diff-format.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4061-diff-indent.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4062-diff-pickaxe.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4063-diff-blobs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4064-diff-oidfind.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4065-diff-anchored.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4066-diff-emit-delay.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4067-diff-partial-clone.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4068-diff-symmetric-merge-base.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4100-apply-stat.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4101-apply-nonl.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4102-apply-rename.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4103-apply-binary.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4104-apply-boundary.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4105-apply-fuzz.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4106-apply-stdin.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4107-apply-ignore-whitespace.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4108-apply-threeway.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4109-apply-multifrag.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4110-apply-scan.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4111-apply-subdir.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4112-apply-renames.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4113-apply-ending.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4114-apply-typechange.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4115-apply-symlink.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4116-apply-reverse.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4117-apply-reject.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4118-apply-empty-context.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4119-apply-config.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4120-apply-popt.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4121-apply-diffs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4122-apply-symlink-inside.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4123-apply-shrink.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4124-apply-ws-rule.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4125-apply-ws-fuzz.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4126-apply-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4127-apply-same-fn.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4128-apply-root.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4129-apply-samemode.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4130-apply-criss-cross-rename.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4131-apply-fake-ancestor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4132-apply-removal.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4133-apply-filenames.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4134-apply-submodule.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4135-apply-weird-filenames.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4136-apply-check.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4137-apply-submodule.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4138-apply-ws-expansion.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4139-apply-escape.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4140-apply-ita.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4150-am.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4151-am-abort.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4152-am-subjects.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4153-am-resume-override-opts.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4200-rerere.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4201-shortlog.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4202-log.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4203-mailmap.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4204-patch-id.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4205-log-pretty-formats.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4206-log-follow-harder-copies.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4207-log-decoration-colors.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4208-log-magic-pathspec.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4209-log-pickaxe.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4210-log-i18n.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4211-line-log.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4212-log-corrupt.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4213-log-tabexpand.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4214-log-graph-octopus.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4215-log-skewed-merges.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4216-log-bloom.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4252-am-options.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4253-am-keep-cr-dos.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4254-am-corrupt.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4255-am-submodule.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4256-am-format-flowed.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4257-am-interactive.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4258-am-quoted-cr.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t4300-merge-tree.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5000-tar-tree.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5001-archive-attr.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5002-archive-attr-pattern.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5003-archive-zip.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5004-archive-corner-cases.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5100-mailinfo.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5150-request-pull.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5200-update-server-info.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5300-pack-object.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5301-sliding-window.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5302-pack-index.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5303-pack-corruption-resilience.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5304-prune.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5305-include-tag.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5306-pack-nobase.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5307-pack-missing-commit.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5308-pack-detect-duplicates.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5309-pack-delta-cycles.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5310-pack-bitmaps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5311-pack-bitmaps-shallow.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5312-prune-corruption.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5313-pack-bounds-checks.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5314-pack-cycle-detection.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5315-pack-objects-compression.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5316-pack-delta-depth.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5317-pack-objects-filter-objects.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5318-commit-graph.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5319-multi-pack-index.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5320-delta-islands.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5321-pack-large-objects.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5322-pack-objects-sparse.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5323-pack-redundant.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5324-split-commit-graph.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5325-reverse-index.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5400-send-pack.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5401-update-hooks.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5402-post-merge-hook.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5403-post-checkout-hook.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5404-tracking-branches.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5405-send-pack-rewind.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5406-remote-rejects.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5407-post-rewrite-hook.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5408-send-pack-stdin.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5409-colorize-remote-messages.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5410-receive-pack-alternates.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5411-proc-receive-hook.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5500-fetch-pack.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5501-fetch-push-alternates.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5502-quickfetch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5503-tagfollow.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5504-fetch-receive-strict.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5505-remote.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5506-remote-groups.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5507-remote-environment.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5509-fetch-push-namespaces.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5510-fetch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5511-refspec.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5512-ls-remote.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5513-fetch-track.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5514-fetch-multiple.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5515-fetch-merge-logic.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5516-fetch-push.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5517-push-mirror.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5518-fetch-exit-status.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5519-push-alternates.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5520-pull.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5521-pull-options.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5522-pull-symlink.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5523-push-upstream.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5524-pull-msg.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5525-fetch-tagopt.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5526-fetch-submodules.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5527-fetch-odd-refs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5528-push-default.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5529-push-errors.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5530-upload-pack-error.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5531-deep-submodule-push.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5532-fetch-proxy.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5533-push-cas.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5534-push-signed.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5535-fetch-push-symref.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5536-fetch-conflicts.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5537-fetch-shallow.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5538-push-shallow.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5539-fetch-http-shallow.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5540-http-push-webdav.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5541-http-push-smart.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5542-push-http-shallow.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5543-atomic-push.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5544-pack-objects-hook.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5545-push-options.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5546-receive-limits.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5547-push-quarantine.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5548-push-porcelain.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5549-fetch-push-http.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5550-http-fetch-dumb.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5551-http-fetch-smart.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5552-skipping-fetch-negotiator.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5553-set-upstream.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5554-noop-fetch-negotiator.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5560-http-backend-noserver.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5561-http-backend.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5562-http-backend-content-length.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5570-git-daemon.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5571-pre-push-hook.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5572-pull-submodule.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5573-pull-verify-signatures.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5580-unc-paths.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5581-http-curl-verbose.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5582-fetch-negative-refspec.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5600-clone-fail-cleanup.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5601-clone.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5602-clone-remote-exec.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5603-clone-dirname.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5604-clone-reference.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5605-clone-local.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5606-clone-options.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5607-clone-bundle.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5608-clone-2gb.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5609-clone-branch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5610-clone-detached.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5611-clone-config.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5612-clone-refspec.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5613-info-alternate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5614-clone-submodules-shallow.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5615-alternate-env.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5616-partial-clone.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5617-clone-submodules-remote.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5618-alternate-refs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5700-protocol-v1.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5701-git-serve.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5702-protocol-v2.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5703-upload-pack-ref-in-want.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5704-protocol-violations.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5705-session-id-in-capabilities.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5801-remote-helpers.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5802-connect-helper.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5810-proto-disable-local.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5811-proto-disable-git.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5812-proto-disable-http.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5813-proto-disable-ssh.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5814-proto-disable-ext.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5815-submodule-protos.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t5900-repo-selection.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6000-rev-list-misc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6001-rev-list-graft.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6002-rev-list-bisect.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6003-rev-list-topo-order.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6004-rev-list-path-optim.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6005-rev-list-count.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6006-rev-list-format.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6007-rev-list-cherry-pick-file.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6008-rev-list-submodule.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6009-rev-list-parent.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6010-merge-base.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6011-rev-list-with-bad-commit.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6012-rev-list-simplify.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6013-rev-list-reverse-parents.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6014-rev-list-all.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6016-rev-list-graph-simplify-history.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6017-rev-list-stdin.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6018-rev-list-glob.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6019-rev-list-ancestry-path.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6020-bundle-misc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6030-bisect-porcelain.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6040-tracking-info.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6041-bisect-submodule.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6050-replace.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6060-merge-index.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6100-rev-list-in-order.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6101-rev-parse-parents.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6102-rev-list-unexpected-objects.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6110-rev-list-sparse.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6111-rev-list-treesame.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6112-rev-list-filters-objects.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6113-rev-list-bitmap-filters.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6114-keep-packs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6115-rev-list-du.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6120-describe.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6130-pathspec-noglob.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6131-pathspec-icase.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6132-pathspec-exclude.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6133-pathspec-rev-dwim.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6134-pathspec-in-submodule.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6135-pathspec-with-attrs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6136-pathspec-in-bare.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6200-fmt-merge-msg.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6300-for-each-ref.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6301-for-each-ref-errors.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6302-for-each-ref-filter.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6400-merge-df.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6401-merge-criss-cross.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6402-merge-rename.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6403-merge-file.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6404-recursive-merge.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6405-merge-symlinks.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6406-merge-attr.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6407-merge-binary.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6408-merge-up-to-date.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6409-merge-subtree.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6411-merge-filemode.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6412-merge-large-rename.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6413-merge-crlf.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6414-merge-rename-nocruft.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6415-merge-dir-to-symlink.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6416-recursive-corner-cases.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6417-merge-ours-theirs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6418-merge-text-auto.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6419-merge-ignorecase.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6421-merge-partial-clone.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6422-merge-rename-corner-cases.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6423-merge-rename-directories.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6424-merge-unrelated-index-changes.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6425-merge-rename-delete.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6426-merge-skip-unneeded-updates.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6427-diff3-conflict-markers.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6428-merge-conflicts-sparse.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6429-merge-sequence-rename-caching.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6430-merge-recursive.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6431-merge-criscross.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6432-merge-recursive-space-options.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6433-merge-toplevel.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6434-merge-recursive-rename-options.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6435-merge-sparse.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6436-merge-overwrite.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6437-submodule-merge.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6438-submodule-directory-file-conflicts.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6439-merge-co-error-msgs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6500-gc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6501-freshen-objects.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t6600-test-reach.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7001-mv.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7003-filter-branch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7004-tag.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7005-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7006-pager.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7007-show.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7008-filter-branch-null-sha1.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7010-setup.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7011-skip-worktree-reading.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7012-skip-worktree-writing.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7030-verify-tag.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7060-wtstatus.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7061-wtstatus-ignore.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7062-wtstatus-ignorecase.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7063-status-untracked-cache.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7064-wtstatus-pv2.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7101-reset-empty-subdirs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7102-reset.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7103-reset-bare.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7104-reset-hard.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7105-reset-patch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7106-reset-unborn-branch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7107-reset-pathspec-file.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7110-reset-merge.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7111-reset-table.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7112-reset-submodule.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7113-post-index-change-hook.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7201-co.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7300-clean.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7301-clean-interactive.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7400-submodule-basic.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7401-submodule-summary.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7402-submodule-rebase.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7403-submodule-sync.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7406-submodule-update.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7407-submodule-foreach.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7408-submodule-reference.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7409-submodule-detached-work-tree.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7411-submodule-config.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7412-submodule-absorbgitdirs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7413-submodule-is-active.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7414-submodule-mistakes.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7416-submodule-dash-url.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7417-submodule-path-url.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7418-submodule-sparse-gitmodules.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7419-submodule-set-branch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7420-submodule-set-url.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7421-submodule-summary-add.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7450-bad-git-dotfiles.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7500-commit-template-squash-signoff.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7501-commit-basic-functionality.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7502-commit-porcelain.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7503-pre-commit-and-pre-merge-commit-hooks.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7504-commit-msg-hook.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7505-prepare-commit-msg-hook.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7506-status-submodule.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7507-commit-verbose.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7508-status.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7509-commit-authorship.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7510-signed-commit.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7511-status-index.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7512-status-help.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7513-interpret-trailers.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7514-commit-patch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7515-status-symlinks.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7516-commit-races.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7517-per-repo-email.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7518-ident-corner-cases.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7519-status-fsmonitor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7520-ignored-hook-warning.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7521-ignored-mode.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7525-status-rename.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7526-commit-pathspec-file.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7600-merge.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7601-merge-pull-config.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7602-merge-octopus-many.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7603-merge-reduce-heads.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7604-merge-custom-message.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7605-merge-resolve.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7606-merge-custom.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7608-merge-messages.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7610-mergetool.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7611-merge-abort.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7612-merge-verify-signatures.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7614-merge-signoff.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7700-repack.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7701-repack-unpack-unreachable.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7702-repack-cyclic-alternate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7703-repack-geometric.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7800-difftool.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7810-grep.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7811-grep-open.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7812-grep-icase-non-ascii.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7813-grep-icase-iso.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7814-grep-recurse-submodules.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7815-grep-binary.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7816-grep-binary-pattern.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7817-grep-sparse-checkout.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t7900-maintenance.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t8001-annotate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t8002-blame.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t8003-blame-corner-cases.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t8004-blame-with-conflicts.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t8005-blame-i18n.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t8006-blame-textconv.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t8007-cat-file-textconv.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t8008-blame-formats.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t8009-blame-vs-topicbranches.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t8010-cat-file-filters.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t8011-blame-split-file.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t8012-blame-colors.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t8013-blame-ignore-revs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t8014-blame-ignore-fuzzy.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9001-send-email.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9002-column.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9003-help-autocorrect.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9004-example.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9100-git-svn-basic.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9101-git-svn-props.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9102-git-svn-deep-rmdir.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9103-git-svn-tracked-directory-removed.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9104-git-svn-follow-parent.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9105-git-svn-commit-diff.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9106-git-svn-commit-diff-clobber.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9107-git-svn-migrate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9108-git-svn-glob.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9109-git-svn-multi-glob.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9110-git-svn-use-svm-props.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9111-git-svn-use-svnsync-props.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9112-git-svn-md5less-file.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9113-git-svn-dcommit-new-file.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9114-git-svn-dcommit-merge.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9115-git-svn-dcommit-funky-renames.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9116-git-svn-log.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9117-git-svn-init-clone.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9118-git-svn-funky-branch-names.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9119-git-svn-info.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9120-git-svn-clone-with-percent-escapes.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9121-git-svn-fetch-renamed-dir.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9122-git-svn-author.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9123-git-svn-rebuild-with-rewriteroot.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9124-git-svn-dcommit-auto-props.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9125-git-svn-multi-glob-branch-names.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9126-git-svn-follow-deleted-readded-directory.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9127-git-svn-partial-rebuild.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9128-git-svn-cmd-branch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9129-git-svn-i18n-commitencoding.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9130-git-svn-authors-file.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9131-git-svn-empty-symlink.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9132-git-svn-broken-symlink.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9133-git-svn-nested-git-repo.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9134-git-svn-ignore-paths.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9135-git-svn-moved-branch-empty-file.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9136-git-svn-recreated-branch-empty-file.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9137-git-svn-dcommit-clobber-series.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9138-git-svn-authors-prog.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9139-git-svn-non-utf8-commitencoding.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9140-git-svn-reset.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9141-git-svn-multiple-branches.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9142-git-svn-shallow-clone.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9143-git-svn-gc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9144-git-svn-old-rev_map.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9145-git-svn-master-branch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9146-git-svn-empty-dirs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9147-git-svn-include-paths.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9148-git-svn-propset.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9150-svk-mergetickets.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9151-svn-mergeinfo.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9152-svn-empty-dirs-after-gc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9153-git-svn-rewrite-uuid.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9154-git-svn-fancy-glob.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9155-git-svn-fetch-deleted-tag.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9156-git-svn-fetch-deleted-tag-2.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9157-git-svn-fetch-merge.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9158-git-svn-mergeinfo.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9159-git-svn-no-parent-mergeinfo.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9160-git-svn-preserve-empty-dirs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9161-git-svn-mergeinfo-push.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9162-git-svn-dcommit-interactive.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9163-git-svn-reset-clears-caches.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9164-git-svn-dcommit-concurrent.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9165-git-svn-fetch-merge-branch-of-branch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9166-git-svn-fetch-merge-branch-of-branch2.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9167-git-svn-cmd-branch-subproject.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9168-git-svn-partially-globbed-names.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9169-git-svn-dcommit-crlf.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9200-git-cvsexportcommit.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9300-fast-import.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9301-fast-import-notes.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9302-fast-import-unpack-limit.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9303-fast-import-compression.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9304-fast-import-marks.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9350-fast-export.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9351-fast-export-anonymize.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9400-git-cvsserver-server.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9401-git-cvsserver-crlf.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9402-git-cvsserver-refs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9500-gitweb-standalone-no-errors.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9501-gitweb-standalone-http-status.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9502-gitweb-standalone-parse-output.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9600-cvsimport.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9601-cvsimport-vendor-branch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9602-cvsimport-branches-tags.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9603-cvsimport-patchsets.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9604-cvsimport-timestamps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9700-perl-git.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9800-git-p4-basic.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9801-git-p4-branch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9802-git-p4-filetype.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9803-git-p4-shell-metachars.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9804-git-p4-label.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9805-git-p4-skip-submit-edit.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9806-git-p4-options.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9807-git-p4-submit.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9808-git-p4-chdir.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9809-git-p4-client-view.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9810-git-p4-rcs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9811-git-p4-label-import.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9812-git-p4-wildcards.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9813-git-p4-preserve-users.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9814-git-p4-rename.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9815-git-p4-submit-fail.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9816-git-p4-locked.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9817-git-p4-exclude.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9818-git-p4-block.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9819-git-p4-case-folding.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9820-git-p4-editor-handling.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9821-git-p4-path-variations.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9822-git-p4-path-encoding.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9823-git-p4-mock-lfs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9824-git-p4-git-lfs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9825-git-p4-handle-utf16-without-bom.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9826-git-p4-keep-empty-commits.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9827-git-p4-change-filetype.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9828-git-p4-map-user.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9829-git-p4-jobs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9830-git-p4-symlink-dir.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9831-git-p4-triggers.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9832-unshelve.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9833-errors.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9834-git-p4-file-dir-bug.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9901-git-web--browse.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9902-completion.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
t/t9903-bash-prompt.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/sh"
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
configure flags: --prefix=/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1 ac_cv_prog_CURL_CONFIG=/nix/store/pk2nhdgk4xgwv1c6l06lr1x035ds4r8f-curl-aarch64-unknown-linux-gnu-7.79.1-dev/bin/curl-config ac_cv_fread_reads_directories=yes ac_cv_snprintf_returns_bogus=no ac_cv_iconv_omits_bom=no --build=x86_64-unknown-linux-gnu --host=aarch64-unknown-linux-gnu
configure: Setting lib to 'lib' (the default)
configure: Will try -pthread then -lpthread to enable POSIX Threads.
configure: CHECKS for site configuration
checking for aarch64-unknown-linux-gnu-gcc... aarch64-unknown-linux-gnu-gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... yes
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether aarch64-unknown-linux-gnu-gcc accepts -g... yes
checking for aarch64-unknown-linux-gnu-gcc option to enable C11 features... none needed
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for size_t... yes
checking for working alloca.h... yes
checking for alloca... yes
configure: CHECKS for programs
checking for aarch64-unknown-linux-gnu-cc... (cached) aarch64-unknown-linux-gnu-gcc
checking whether the compiler supports GNU C... (cached) yes
checking whether aarch64-unknown-linux-gnu-gcc accepts -g... (cached) yes
checking for aarch64-unknown-linux-gnu-gcc option to enable C11 features... (cached) none needed
checking for inline... inline
checking if linker supports -R... no
checking if linker supports -Wl,-rpath,... yes
checking for aarch64-unknown-linux-gnu-gar... aarch64-unknown-linux-gnu-ar
checking for gtar... no
checking for tar... tar
checking for gnudiff... no
checking for gdiff... no
checking for diff... diff
checking for asciidoc... no
Using 'grep -a' for sane_grep
configure: CHECKS for libraries
checking for SHA1_Init in -lcrypto... yes
checking for curl_global_init in -lcurl... yes
checking for curl-config... (cached) /nix/store/pk2nhdgk4xgwv1c6l06lr1x035ds4r8f-curl-aarch64-unknown-linux-gnu-7.79.1-dev/bin/curl-config
configure: Setting CURL_LDFLAGS to '-L/nix/store/4p2axd4aygzn2xk1abzyr82i6krq2h8d-curl-aarch64-unknown-linux-gnu-7.79.1/lib -lcurl'
checking for XML_ParserCreate in -lexpat... yes
checking for iconv in -lc... yes
checking for deflateBound in -lz... yes
checking for socket in -lc... yes
checking for inet_ntop... yes
checking for inet_pton... yes
checking for hstrerror... yes
checking for basename in -lc... yes
checking if libc contains libintl... yes
checking for libintl.h... yes
configure: CHECKS for header files
checking for sys/select.h... yes
checking for poll.h... yes
checking for sys/poll.h... yes
checking for inttypes.h... (cached) yes
checking for old iconv()... no
checking whether iconv omits bom for utf-16 and utf-32... (cached) no
configure: CHECKS for typedefs, structures, and compiler characteristics
checking for socklen_t... yes
checking for struct itimerval... yes
checking for struct stat.st_mtimespec.tv_nsec... no
checking for struct stat.st_mtim.tv_nsec... yes
checking for struct dirent.d_type... yes
checking for struct passwd.pw_gecos... yes
checking for struct sockaddr_storage... yes
checking for struct addrinfo... yes
checking for getaddrinfo... yes
checking for library containing getaddrinfo... none required
checking how to run the C preprocessor... aarch64-unknown-linux-gnu-gcc -E
checking for grep that handles long lines and -e... /nix/store/d9s8wm3yp5m8z2r6sljlsig4kx5hssax-gnugrep-3.7/bin/grep
checking for egrep... /nix/store/d9s8wm3yp5m8z2r6sljlsig4kx5hssax-gnugrep-3.7/bin/grep -E
checking whether the platform regex supports REG_STARTEND... yes
checking whether system succeeds to read fopen'ed directory... (cached) yes
checking whether snprintf() and/or vsnprintf() return bogus value... (cached) no
checking whether the platform uses typical file type bits... yes
configure: CHECKS for library functions
checking for libgen.h... yes
checking for paths.h... yes
checking for libcharset.h... no
checking for strings.h... (cached) yes
checking for locale_charset in -liconv... no
checking for locale_charset in -lcharset... no
checking for clock_gettime... yes
checking for library containing clock_gettime... none required
checking for CLOCK_MONOTONIC... yes
checking for setitimer... yes
checking for library containing setitimer... none required
checking for strcasestr... yes
checking for library containing strcasestr... none required
checking for memmem... yes
checking for library containing memmem... none required
checking for strlcpy... no
checking for uintmax_t... yes
checking for strtoumax... yes
checking for library containing strtoumax... none required
checking for setenv... yes
checking for library containing setenv... none required
checking for unsetenv... yes
checking for library containing unsetenv... none required
checking for mkdtemp... yes
checking for library containing mkdtemp... none required
checking for initgroups... yes
checking for library containing initgroups... none required
checking for getdelim... yes
checking for library containing getdelim... none required
checking for BSD sysctl... no
checking for POSIX Threads with ''... no
checking for POSIX Threads with '-mt'... no
checking for POSIX Threads with '-pthread'... yes
configure: creating ./config.status
config.status: creating config.mak.autogen
config.status: executing config.mak.autogen commands
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j22 -l22 SHELL=/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/bash prefix=\$\{out\} SHELL_PATH=/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/bash NO_PERL=1 NO_PYTHON=1 sysconfdir=/etc perllibdir=/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/lib/perl5/site_perl/5.34.0
GIT_VERSION = 2.33.1
    * new build flags
    CC fuzz-commit-graph.o
    CC fuzz-pack-headers.o
    CC fuzz-pack-idx.o
    CC daemon.o
    CC common-main.o
    CC abspath.o
    CC add-interactive.o
    CC add-patch.o
    CC advice.o
    CC alias.o
    CC alloc.o
    * new link flags
    CC archive-tar.o
    CC apply.o
    CC archive-zip.o
    CC archive.o
    CC base85.o
    CC bisect.o
    CC blob.o
    CC blame.o
    * new prefix flags
    CC bloom.o
    CC branch.o
    CC bulk-checkin.o
    CC bundle.o
    CC cache-tree.o
    CC cbtree.o
    CC chdir-notify.o
    CC checkout.o
    CC chunk-format.o
    CC color.o
    CC column.o
    CC combine-diff.o
    CC commit-graph.o
    CC commit-reach.o
    CC commit.o
    CC compat/obstack.o
    CC compat/terminal.o
    CC config.o
    CC connect.o
    CC connected.o
    CC convert.o
    CC copy.o
    CC credential.o
    CC csum-file.o
    CC ctype.o
    CC date.o
    CC decorate.o
    CC delta-islands.o
    CC diff-delta.o
    CC diff-merges.o
    CC diff-lib.o
    CC diff-no-index.o
    CC diff.o
    CC diffcore-break.o
    CC diffcore-delta.o
    CC diffcore-order.o
    CC diffcore-pickaxe.o
    CC diffcore-rename.o
    CC diffcore-rotate.o
    CC dir-iterator.o
    CC dir.o
    CC editor.o
    CC entry.o
    CC environment.o
    CC ewah/bitmap.o
    CC ewah/ewah_bitmap.o
    CC ewah/ewah_io.o
    CC ewah/ewah_rlw.o
    CC exec-cmd.o
    CC fetch-negotiator.o
    CC fetch-pack.o
    CC fmt-merge-msg.o
    CC fsck.o
    CC fsmonitor.o
    CC gettext.o
    CC gpg-interface.o
    CC graph.o
    CC grep.o
    CC hash-lookup.o
    CC hashmap.o
    GEN command-list.h
    CC hex.o
    CC ident.o
    CC json-writer.o
    CC kwset.o
    CC levenshtein.o
    CC line-log.o
    CC line-range.o
    CC linear-assignment.o
    CC list-objects-filter-options.o
    CC list-objects-filter.o
    CC list-objects.o
    CC ll-merge.o
    CC lockfile.o
    CC log-tree.o
    CC ls-refs.o
    CC mailinfo.o
    CC mailmap.o
    CC match-trees.o
    CC mem-pool.o
    CC merge-blobs.o
    CC merge-ort.o
    CC merge-ort-wrappers.o
    CC merge-recursive.o
    CC merge.o
    CC mergesort.o
    CC midx.o
    CC name-hash.o
    CC negotiator/default.o
    CC negotiator/noop.o
    CC negotiator/skipping.o
    CC notes-cache.o
    CC notes-merge.o
    CC notes-utils.o
    CC notes.o
    CC object-file.o
    CC object-name.o
    CC object.o
    CC oid-array.o
    CC oidmap.o
    CC oidset.o
    CC oidtree.o
    CC pack-bitmap-write.o
    CC pack-bitmap.o
    CC pack-check.o
    CC pack-objects.o
    CC pack-revindex.o
    CC pack-write.o
    CC packfile.o
    CC pager.o
    CC parallel-checkout.o
    CC parse-options-cb.o
    CC parse-options.o
    CC patch-delta.o
    CC patch-ids.o
    CC path.o
    CC pathspec.o
    CC pkt-line.o
    CC preload-index.o
    CC pretty.o
    CC prio-queue.o
    CC progress.o
    CC promisor-remote.o
    CC prompt.o
    CC protocol.o
    CC protocol-caps.o
    CC prune-packed.o
    CC quote.o
    CC range-diff.o
    CC reachable.o
    CC read-cache.o
    CC rebase-interactive.o
    CC rebase.o
    CC ref-filter.o
    CC reflog-walk.o
    CC refs.o
    CC refs/debug.o
    CC refs/files-backend.o
    CC refs/iterator.o
    CC refs/packed-backend.o
    CC refs/ref-cache.o
    CC refspec.o
    CC remote.o
    CC replace-object.o
    CC repo-settings.o
    CC repository.o
    CC rerere.o
    CC reset.o
    CC resolve-undo.o
    CC revision.o
    CC run-command.o
    CC send-pack.o
    CC sequencer.o
    CC serve.o
    CC server-info.o
    CC setup.o
    CC shallow.o
    CC sideband.o
    CC sigchain.o
    CC sparse-index.o
    CC split-index.o
    CC stable-qsort.o
    CC strbuf.o
    CC streaming.o
    CC string-list.o
    CC strmap.o
    CC strvec.o
    CC sub-process.o
    CC submodule-config.o
    CC submodule.o
    CC symlinks.o
    CC tag.o
    CC tempfile.o
    CC thread-utils.o
    CC tmp-objdir.o
    CC trace.o
    CC trace2.o
    CC trace2/tr2_cfg.o
    CC trace2/tr2_cmd_name.o
    CC trace2/tr2_dst.o
    CC trace2/tr2_sid.o
    CC trace2/tr2_sysenv.o
    CC trace2/tr2_tbuf.o
    CC trace2/tr2_tgt_event.o
    CC trace2/tr2_tgt_normal.o
    CC trace2/tr2_tgt_perf.o
    CC trace2/tr2_tls.o
    CC trailer.o
    CC transport-helper.o
    CC transport.o
    CC tree-diff.o
    CC tree-walk.o
    CC tree.o
    CC unpack-trees.o
    CC upload-pack.o
    CC url.o
    CC urlmatch.o
    CC usage.o
    CC userdiff.o
    CC utf8.o
    CC varint.o
    CC versioncmp.o
    CC walker.o
    CC wildmatch.o
    CC worktree.o
    CC wrapper.o
    CC write-or-die.o
    CC ws.o
    CC wt-status.o
    CC xdiff-interface.o
    CC zlib.o
    CC unix-socket.o
    CC unix-stream-server.o
    CC compat/simple-ipc/ipc-shared.o
    CC compat/simple-ipc/ipc-unix-socket.o
    CC sha1dc_git.o
    CC sha1dc/sha1.o
    CC sha1dc/ubc_check.o
    CC sha256/block/sha256.o
    CC compat/fopen.o
    CC compat/strlcpy.o
    CC compat/qsort_s.o
    CC xdiff/xdiffi.o
    CC xdiff/xemit.o
    CC xdiff/xhistogram.o
    CC xdiff/xmerge.o
    CC xdiff/xpatience.o
    CC xdiff/xprepare.o
    CC xdiff/xutils.o
    CC http-backend.o
    CC imap-send.o
    CC http.o
    CC sh-i18n--envsubst.o
    CC shell.o
    CC http-walker.o
    CC http-fetch.o
    CC http-push.o
    CC remote-curl.o
    * new script parameters
    GEN git-instaweb
    CC git.o
    CC builtin/add.o
    CC builtin/am.o
    CC builtin/annotate.o
    CC builtin/apply.o
    CC builtin/archive.o
    CC builtin/bisect--helper.o
    CC builtin/blame.o
    CC builtin/branch.o
    CC builtin/bugreport.o
    CC builtin/bundle.o
    CC builtin/cat-file.o
    CC builtin/check-attr.o
    CC builtin/check-ignore.o
    CC builtin/check-mailmap.o
    CC builtin/check-ref-format.o
    CC builtin/checkout--worker.o
    CC builtin/checkout-index.o
    CC builtin/checkout.o
    CC builtin/clean.o
    CC builtin/clone.o
    CC builtin/column.o
    CC builtin/commit-graph.o
    CC builtin/commit-tree.o
    CC builtin/commit.o
    CC builtin/config.o
    CC builtin/count-objects.o
    CC builtin/credential-cache--daemon.o
    CC builtin/credential-cache.o
    CC builtin/credential-store.o
    CC builtin/credential.o
    CC builtin/describe.o
    CC builtin/diff-files.o
    CC builtin/diff-index.o
    CC builtin/diff-tree.o
    CC builtin/diff.o
    CC builtin/difftool.o
    CC builtin/env--helper.o
    CC builtin/fast-export.o
    CC builtin/fast-import.o
    CC builtin/fetch-pack.o
    CC builtin/fetch.o
    CC builtin/fmt-merge-msg.o
    CC builtin/for-each-ref.o
    CC builtin/for-each-repo.o
    CC builtin/fsck.o
    CC builtin/gc.o
    CC builtin/get-tar-commit-id.o
    CC builtin/grep.o
    CC builtin/hash-object.o
    GEN config-list.h
    CC builtin/index-pack.o
    CC builtin/init-db.o
    CC builtin/interpret-trailers.o
    CC builtin/log.o
    CC builtin/ls-files.o
    CC builtin/ls-remote.o
    CC builtin/ls-tree.o
    CC builtin/mailinfo.o
    CC builtin/mailsplit.o
    CC builtin/merge-base.o
    CC builtin/merge-file.o
    CC builtin/merge-index.o
    CC builtin/merge-ours.o
    CC builtin/merge-recursive.o
    CC builtin/merge-tree.o
    CC builtin/merge.o
    CC builtin/mktag.o
    CC builtin/mktree.o
    CC builtin/multi-pack-index.o
    CC builtin/mv.o
    CC builtin/name-rev.o
    CC builtin/notes.o
    CC builtin/pack-objects.o
    CC builtin/pack-redundant.o
    CC builtin/pack-refs.o
    CC builtin/patch-id.o
    CC builtin/prune-packed.o
    CC builtin/prune.o
    CC builtin/pull.o
    CC builtin/push.o
    CC builtin/range-diff.o
    CC builtin/read-tree.o
    CC builtin/rebase.o
    CC builtin/receive-pack.o
    CC builtin/reflog.o
    CC builtin/remote-ext.o
    CC builtin/remote-fd.o
    CC builtin/remote.o
    CC builtin/repack.o
    CC builtin/replace.o
    CC builtin/rerere.o
    CC builtin/reset.o
    CC builtin/rev-list.o
    CC builtin/rev-parse.o
    CC builtin/revert.o
    CC builtin/rm.o
    CC builtin/send-pack.o
    CC builtin/shortlog.o
    CC builtin/show-branch.o
    CC builtin/show-index.o
    CC builtin/show-ref.o
    CC builtin/sparse-checkout.o
    CC builtin/stash.o
    CC builtin/stripspace.o
    CC builtin/submodule--helper.o
    CC builtin/symbolic-ref.o
    CC builtin/tag.o
    CC builtin/unpack-file.o
    CC builtin/unpack-objects.o
    CC builtin/update-index.o
    CC builtin/update-ref.o
    CC builtin/update-server-info.o
    CC builtin/upload-archive.o
    CC builtin/upload-pack.o
    CC builtin/var.o
    CC builtin/verify-commit.o
    CC builtin/verify-pack.o
    CC builtin/verify-tag.o
    CC builtin/worktree.o
    CC builtin/write-tree.o
    GEN git-mergetool--lib
    GEN git-rebase--preserve-merges
    GEN git-sh-i18n
    GEN git-sh-setup
    CC attr.o
    CC help.o
    CC version.o
    AR xdiff/lib.a
    GEN git-bisect
    GEN git-difftool--helper
    GEN git-filter-branch
    GEN git-merge-octopus
    GEN git-merge-one-file
    GEN git-merge-resolve
    GEN git-mergetool
    GEN git-quiltimport
    GEN git-request-pull
    GEN git-submodule
    GEN git-web--browse
    GEN git-archimport
    GEN git-add--interactive
    GEN git-cvsexportcommit
    GEN git-cvsimport
    GEN git-cvsserver
    GEN git-send-email
    GEN git-svn
    GEN git-p4
    CC builtin/help.o
    AR libgit.a
    LINK git-daemon
    LINK git-http-backend
    LINK git-imap-send
    LINK git-sh-i18n--envsubst
    LINK git-shell
    LINK git-http-fetch
    LINK git-http-push
    LINK git-remote-http
    LN/CP git-remote-https
    LN/CP git-remote-ftp
    LN/CP git-remote-ftps
    LINK git
    BUILTIN git-add
    BUILTIN git-am
    BUILTIN git-annotate
    BUILTIN git-apply
    BUILTIN git-archive
    BUILTIN git-bisect--helper
    BUILTIN git-blame
    BUILTIN git-branch
    BUILTIN git-bugreport
    BUILTIN git-bundle
    BUILTIN git-cat-file
    BUILTIN git-check-attr
    BUILTIN git-check-ignore
    BUILTIN git-check-mailmap
    BUILTIN git-check-ref-format
    BUILTIN git-checkout--worker
    BUILTIN git-checkout-index
    BUILTIN git-checkout
    BUILTIN git-clean
    BUILTIN git-clone
    BUILTIN git-column
    BUILTIN git-commit-graph
    BUILTIN git-commit-tree
    BUILTIN git-commit
    BUILTIN git-config
    BUILTIN git-count-objects
    BUILTIN git-credential-cache--daemon
    BUILTIN git-credential-cache
    BUILTIN git-credential-store
    BUILTIN git-credential
    BUILTIN git-describe
    BUILTIN git-diff-files
    BUILTIN git-diff-index
    BUILTIN git-diff-tree
    BUILTIN git-diff
    BUILTIN git-difftool
    BUILTIN git-env--helper
    BUILTIN git-fast-export
    BUILTIN git-fast-import
    BUILTIN git-fetch-pack
    BUILTIN git-fetch
    BUILTIN git-fmt-merge-msg
    BUILTIN git-for-each-ref
    BUILTIN git-for-each-repo
    BUILTIN git-fsck
    BUILTIN git-gc
    BUILTIN git-get-tar-commit-id
    BUILTIN git-grep
    BUILTIN git-hash-object
    BUILTIN git-help
    BUILTIN git-index-pack
    BUILTIN git-init-db
    BUILTIN git-interpret-trailers
    BUILTIN git-log
    BUILTIN git-ls-files
    BUILTIN git-ls-remote
    BUILTIN git-ls-tree
    BUILTIN git-mailinfo
    BUILTIN git-mailsplit
    BUILTIN git-merge-base
    BUILTIN git-merge-file
    BUILTIN git-merge-index
    BUILTIN git-merge-ours
    BUILTIN git-merge-recursive
    BUILTIN git-merge-tree
    BUILTIN git-merge
    BUILTIN git-mktag
    BUILTIN git-mktree
    BUILTIN git-multi-pack-index
    BUILTIN git-mv
    BUILTIN git-name-rev
    BUILTIN git-notes
    BUILTIN git-pack-objects
    BUILTIN git-pack-redundant
    BUILTIN git-pack-refs
    BUILTIN git-patch-id
    BUILTIN git-prune-packed
    BUILTIN git-prune
    BUILTIN git-pull
    BUILTIN git-push
    BUILTIN git-range-diff
    BUILTIN git-read-tree
    BUILTIN git-rebase
    BUILTIN git-receive-pack
    BUILTIN git-reflog
    BUILTIN git-remote-ext
    BUILTIN git-remote-fd
    BUILTIN git-remote
    BUILTIN git-repack
    BUILTIN git-replace
    BUILTIN git-rerere
    BUILTIN git-reset
    BUILTIN git-rev-list
    BUILTIN git-rev-parse
    BUILTIN git-revert
    BUILTIN git-rm
    BUILTIN git-send-pack
    BUILTIN git-shortlog
    BUILTIN git-show-branch
    BUILTIN git-show-index
    BUILTIN git-show-ref
    BUILTIN git-sparse-checkout
    BUILTIN git-stash
    BUILTIN git-stripspace
    BUILTIN git-submodule--helper
    BUILTIN git-symbolic-ref
    BUILTIN git-tag
    BUILTIN git-unpack-file
    BUILTIN git-unpack-objects
    BUILTIN git-update-index
    BUILTIN git-update-ref
    BUILTIN git-update-server-info
    BUILTIN git-upload-archive
    BUILTIN git-upload-pack
    BUILTIN git-var
    BUILTIN git-verify-commit
    BUILTIN git-verify-pack
    BUILTIN git-verify-tag
    BUILTIN git-worktree
    BUILTIN git-write-tree
    BUILTIN git-cherry
    BUILTIN git-cherry-pick
    BUILTIN git-format-patch
    BUILTIN git-fsck-objects
    BUILTIN git-init
    BUILTIN git-maintenance
    BUILTIN git-merge-subtree
    BUILTIN git-restore
    BUILTIN git-show
    BUILTIN git-stage
    BUILTIN git-status
    BUILTIN git-switch
    BUILTIN git-whatchanged
    SUBDIR git-gui
GITGUI_VERSION = 0.21.0.99.gdf4f9e
    * new locations or Tcl/Tk interpreter
    MSGFMT    po/bg.msg     MSGFMT    po/de.msg     MSGFMT    po/el.msg     MSGFMT    po/fr.msg     MSGFMT    po/hu.msg     MSGFMT    po/it.msg     MSGFMT    po/ja.msg     MSGFMT    po/nb.msg     MSGFMT po/pt_br.msg     MSGFMT po/pt_pt.msg     MSGFMT    po/ru.msg     MSGFMT    po/sv.msg     MSGFMT    po/vi.msg     MSGFMT po/zh_cn.msg 579 translated.
381 translated, 4 fuzzy, 6 untranslated.
514 translated.
520 translated.
519 translated, 1 untranslated.
    GEN git-gui
565 translated.
474 translated, 39 untranslated.
    INDEX lib/
546 translated, 1 untranslated.
    * tclsh failed; using unoptimized loading
520 translated.
547 translated.
366 translated, 7 fuzzy, 17 untranslated.
579 translated.
550 translated.
543 translated.
    SUBDIR gitk-git
Generating catalog po/bg.msg
msgfmt --statistics --tcl po/bg.po -l bg -d po/
Generating catalog po/ca.msg
Generating catalog po/de.msg
msgfmt --statistics --tcl po/ca.po -l ca -d po/
    * new Tcl/Tk interpreter location
msgfmt --statistics --tcl po/de.po -l de -d po/
Generating catalog po/es.msg
msgfmt --statistics --tcl po/es.po -l es -d po/
Generating catalog po/fr.msg
msgfmt --statistics --tcl po/fr.po -l fr -d po/
Generating catalog po/hu.msg
msgfmt --statistics --tcl po/hu.po -l hu -d po/
Generating catalog po/it.msg
Generating catalog po/ja.msg
msgfmt --statistics --tcl po/it.po -l it -d po/
msgfmt --statistics --tcl po/ja.po -l ja -d po/
Generating catalog po/pt_br.msg
msgfmt --statistics --tcl po/pt_br.po -l pt_br -d po/
Generating catalog po/pt_pt.msg
msgfmt --statistics --tcl po/pt_pt.po -l pt_pt -d po/
Generating catalog po/ru.msg
msgfmt --statistics --tcl po/ru.po -l ru -d po/
Generating catalog po/sv.msg
msgfmt --statistics --tcl po/sv.po -l sv -d po/
Generating catalog po/vi.msg
307 translated messages.
msgfmt --statistics --tcl po/vi.po -l vi -d po/
184 translated messages, 46 fuzzy translations, 77 untranslated messages.
307 translated messages.
Generating catalog po/zh_cn.msg
317 translated messages.
msgfmt --statistics --tcl po/zh_cn.po -l zh_cn -d po/
    GEN gitk-wish
277 translated messages, 18 fuzzy translations, 12 untranslated messages.
311 translated messages.
274 translated messages, 17 fuzzy translations, 16 untranslated messages.
311 translated messages.
279 translated messages, 16 fuzzy translations, 12 untranslated messages.
311 translated messages.
311 translated messages.
317 translated messages.
307 translated messages.
317 translated messages.
    SUBDIR templates
    MSGFMT po/build/locale/bg/LC_MESSAGES/git.mo
    MSGFMT po/build/locale/ca/LC_MESSAGES/git.mo
    MSGFMT po/build/locale/de/LC_MESSAGES/git.mo
    MSGFMT po/build/locale/el/LC_MESSAGES/git.mo
    MSGFMT po/build/locale/es/LC_MESSAGES/git.mo
    MSGFMT po/build/locale/fr/LC_MESSAGES/git.mo
    MSGFMT po/build/locale/id/LC_MESSAGES/git.mo
    MSGFMT po/build/locale/is/LC_MESSAGES/git.mo
    MSGFMT po/build/locale/it/LC_MESSAGES/git.mo
    MSGFMT po/build/locale/ko/LC_MESSAGES/git.mo
    MSGFMT po/build/locale/pl/LC_MESSAGES/git.mo
    MSGFMT po/build/locale/pt_PT/LC_MESSAGES/git.mo
    MSGFMT po/build/locale/ru/LC_MESSAGES/git.mo
    MSGFMT po/build/locale/sv/LC_MESSAGES/git.mo
    MSGFMT po/build/locale/tr/LC_MESSAGES/git.mo
    MSGFMT po/build/locale/vi/LC_MESSAGES/git.mo
    MSGFMT po/build/locale/zh_CN/LC_MESSAGES/git.mo
    MSGFMT po/build/locale/zh_TW/LC_MESSAGES/git.mo
14 translated messages.
3608 translated messages.
2416 translated messages, 2814 untranslated messages.
1038 translated messages, 3325 untranslated messages.
5013 translated messages.
5230 translated messages.
4484 translated messages, 648 fuzzy translations, 72 untranslated messages.
3441 translated messages, 1596 untranslated messages.
2798 translated messages, 1258 fuzzy translations, 1174 untranslated messages.
5230 translated messages.
5229 translated messages, 1 fuzzy translation.
5230 translated messages.
5230 translated messages.
5230 translated messages.
5103 translated messages.
5230 translated messages.
5227 translated messages.
5230 translated messages.
    CC t/helper/test-fake-ssh.o
    CC t/helper/test-tool.o
    CC t/helper/test-advise.o
    CC t/helper/test-bitmap.o
    CC t/helper/test-bloom.o
    CC t/helper/test-chmtime.o
    CC t/helper/test-config.o
    CC t/helper/test-crontab.o
    CC t/helper/test-ctype.o
    CC t/helper/test-date.o
    CC t/helper/test-delta.o
    CC t/helper/test-dir-iterator.o
    CC t/helper/test-drop-caches.o
    CC t/helper/test-dump-cache-tree.o
    CC t/helper/test-dump-fsmonitor.o
    CC t/helper/test-dump-split-index.o
    CC t/helper/test-dump-untracked-cache.o
    CC t/helper/test-example-decorate.o
    CC t/helper/test-fast-rebase.o
    CC t/helper/test-genrandom.o
    CC t/helper/test-genzeros.o
    CC t/helper/test-getcwd.o
    CC t/helper/test-hash-speed.o
    CC t/helper/test-hash.o
    CC t/helper/test-hashmap.o
    CC t/helper/test-index-version.o
    CC t/helper/test-json-writer.o
    CC t/helper/test-lazy-init-name-hash.o
    CC t/helper/test-match-trees.o
    CC t/helper/test-mergesort.o
    CC t/helper/test-mktemp.o
    CC t/helper/test-oid-array.o
    CC t/helper/test-oidmap.o
    CC t/helper/test-oidtree.o
    CC t/helper/test-online-cpus.o
    CC t/helper/test-parse-options.o
    CC t/helper/test-parse-pathspec-file.o
    CC t/helper/test-partial-clone.o
    CC t/helper/test-path-utils.o
    CC t/helper/test-pcre2-config.o
    CC t/helper/test-pkt-line.o
    CC t/helper/test-prio-queue.o
    CC t/helper/test-proc-receive.o
    CC t/helper/test-progress.o
    CC t/helper/test-reach.o
    CC t/helper/test-read-cache.o
    CC t/helper/test-read-graph.o
    CC t/helper/test-read-midx.o
    CC t/helper/test-ref-store.o
    CC t/helper/test-regex.o
    CC t/helper/test-repository.o
    CC t/helper/test-revision-walking.o
    CC t/helper/test-run-command.o
    CC t/helper/test-scrap-cache-tree.o
    CC t/helper/test-serve-v2.o
    CC t/helper/test-sha1.o
    CC t/helper/test-sha256.o
    CC t/helper/test-sigchain.o
    CC t/helper/test-simple-ipc.o
    CC t/helper/test-strcmp-offset.o
    CC t/helper/test-string-list.o
    CC t/helper/test-submodule-config.o
    CC t/helper/test-submodule-nested-repo-config.o
    CC t/helper/test-subprocess.o
    CC t/helper/test-trace2.o
    CC t/helper/test-urlmatch-normalization.o
    CC t/helper/test-userdiff.o
    CC t/helper/test-wildmatch.o
    CC t/helper/test-windows-named-pipe.o
    CC t/helper/test-write-cache.o
    CC t/helper/test-xml-encode.o
    GEN bin-wrappers/git
    GEN bin-wrappers/git-receive-pack
    GEN bin-wrappers/git-shell
    GEN bin-wrappers/git-upload-archive
    GEN bin-wrappers/git-upload-pack
    GEN bin-wrappers/git-cvsserver
    GEN bin-wrappers/test-fake-ssh
    LINK t/helper/test-fake-ssh
    GEN bin-wrappers/test-tool
    LINK t/helper/test-tool
make: Entering directory '/build/git-2.33.1/contrib/subtree'
make -C ../../ GIT-VERSION-FILE
make[1]: Entering directory '/build/git-2.33.1'
make[1]: 'GIT-VERSION-FILE' is up to date.
make[1]: Leaving directory '/build/git-2.33.1'
sed -e '1s|#!.*/sh|#!/bin/sh|' git-subtree.sh >git-subtree
chmod +x git-subtree
make: Leaving directory '/build/git-2.33.1/contrib/subtree'
@nix { "action": "setPhase", "phase": "installPhase" }
installing
install flags: SHELL=/nix/store/hvvpqz9cqadh7nida29a7pzj27c9wmsi-bash-5.1-p8/bin/bash prefix=\$\{out\} SHELL_PATH=/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/bash NO_PERL=1 NO_PYTHON=1 sysconfdir=/etc perllibdir=/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/lib/perl5/site_perl/5.34.0 NO_INSTALL_HARDLINKS=1 install
    SUBDIR git-gui
    SUBDIR gitk-git
    SUBDIR templates
install -d -m 755 '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/bin'
install -d -m 755 '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core'
install  git-daemon git-http-backend git-imap-send git-sh-i18n--envsubst git-shell git-http-fetch git-http-push git-remote-http git-remote-https git-remote-ftp git-remote-ftps git-bisect git-difftool--helper git-filter-branch git-merge-octopus git-merge-one-file git-merge-resolve git-mergetool git-quiltimport git-request-pull git-submodule git-web--browse git-add--interactive git-archimport git-cvsexportcommit git-cvsimport git-cvsserver git-send-email git-svn git-p4 git-instaweb '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core'
install -m 644 git-mergetool--lib git-rebase--preserve-merges git-sh-i18n git-sh-setup '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core'
install git git-receive-pack git-shell git-upload-archive git-upload-pack git-cvsserver '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/bin'
make -C templates DESTDIR='' install
make[1]: Entering directory '/build/git-2.33.1/templates'
install -d -m 755 '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git-core/templates'
(cd blt && tar cf - .) | \
(cd '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git-core/templates' && umask 022 && tar xof -)
make[1]: Leaving directory '/build/git-2.33.1/templates'
install -d -m 755 '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core/mergetools'
install -m 644 mergetools/* '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core/mergetools'
install -d -m 755 '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/locale'
(cd po/build/locale && tar cf - .) | \
(cd '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/locale' && umask 022 && tar xof -)
make -C gitk-git install
make[1]: Entering directory '/build/git-2.33.1/gitk-git'
install -d -m 755 '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/bin'
install -m 755 gitk-wish '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/bin'/gitk
install -d -m 755 '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/gitk/lib/msgs'
install -m 644 po/bg.msg '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/gitk/lib/msgs' &&  install -m 644 po/ca.msg '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/gitk/lib/msgs' &&  install -m 644 po/de.msg '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/gitk/lib/msgs' &&  install -m 644 po/es.msg '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/gitk/lib/msgs' &&  install -m 644 po/fr.msg '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/gitk/lib/msgs' &&  install -m 644 po/hu.msg '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/gitk/lib/msgs' &&  install -m 644 po/it.msg '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/gitk/lib/msgs' &&  install -m 644 po/ja.msg '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/gitk/lib/msgs' &&  install -m 644 po/pt_br.msg '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/gitk/lib/msgs' &&  install -m 644 po/pt_pt.msg '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/gitk/lib/msgs' &&  install -m 644 po/ru.msg '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/gitk/lib/msgs' &&  install -m 644 po/sv.msg '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/gitk/lib/msgs' &&  install -m 644 po/vi.msg '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/gitk/lib/msgs' &&  install -m 644 po/zh_cn.msg '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/gitk/lib/msgs' && true
make[1]: Leaving directory '/build/git-2.33.1/gitk-git'
make -C git-gui gitexecdir='/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core' install
make[1]: Entering directory '/build/git-2.33.1/git-gui'
  DEST /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core
    INSTALL 755 git-gui
    INSTALL 755 git-gui--askpass
    LINK        git-citool -> git-gui
  DEST /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git-gui/lib
    INSTALL 644 tclIndex
    INSTALL 644 about.tcl
    INSTALL 644 blame.tcl
    INSTALL 644 branch.tcl
    INSTALL 644 branch_checkout.tcl
    INSTALL 644 branch_create.tcl
    INSTALL 644 branch_delete.tcl
    INSTALL 644 branch_rename.tcl
    INSTALL 644 browser.tcl
    INSTALL 644 checkout_op.tcl
    INSTALL 644 choose_font.tcl
    INSTALL 644 choose_repository.tcl
    INSTALL 644 choose_rev.tcl
    INSTALL 644 chord.tcl
    INSTALL 644 class.tcl
    INSTALL 644 commit.tcl
    INSTALL 644 console.tcl
    INSTALL 644 database.tcl
    INSTALL 644 date.tcl
    INSTALL 644 diff.tcl
    INSTALL 644 encoding.tcl
    INSTALL 644 error.tcl
    INSTALL 644 index.tcl
    INSTALL 644 line.tcl
    INSTALL 644 logo.tcl
    INSTALL 644 merge.tcl
    INSTALL 644 mergetool.tcl
    INSTALL 644 option.tcl
    INSTALL 644 remote.tcl
    INSTALL 644 remote_add.tcl
    INSTALL 644 remote_branch_delete.tcl
    INSTALL 644 search.tcl
    INSTALL 644 shortcut.tcl
    INSTALL 644 spellcheck.tcl
    INSTALL 644 sshkey.tcl
    INSTALL 644 status_bar.tcl
    INSTALL 644 themed.tcl
    INSTALL 644 tools.tcl
    INSTALL 644 tools_dlg.tcl
    INSTALL 644 transport.tcl
    INSTALL 644 win32.tcl
    INSTALL 644 git-gui.ico
    INSTALL 644 win32_shortcut.js
  DEST /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git-gui/lib/msgs
    INSTALL 644 bg.msg
    INSTALL 644 de.msg
    INSTALL 644 el.msg
    INSTALL 644 fr.msg
    INSTALL 644 hu.msg
    INSTALL 644 it.msg
    INSTALL 644 ja.msg
    INSTALL 644 nb.msg
    INSTALL 644 pt_br.msg
    INSTALL 644 pt_pt.msg
    INSTALL 644 ru.msg
    INSTALL 644 sv.msg
    INSTALL 644 vi.msg
    INSTALL 644 zh_cn.msg
make[1]: Leaving directory '/build/git-2.33.1/git-gui'
bindir=$(cd '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/bin' && pwd) && \
execdir=$(cd '/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core' && pwd) && \
destdir_from_execdir_SQ=$(echo 'libexec/git-core' | sed -e 's|[^/][^/]*|..|g') && \
{ test "$bindir/" = "$execdir/" || \
  for p in git git-shell git-cvsserver; do \
	rm -f "$execdir/$p" && \
	test -n "" && \
	ln -s "$destdir_from_execdir_SQ/bin/$p" "$execdir/$p" || \
	{ test -z "1" && \
	  ln "$bindir/$p" "$execdir/$p" 2>/dev/null || \
	  cp "$bindir/$p" "$execdir/$p" || exit; } \
  done; \
} && \
for p in git-receive-pack git-upload-archive git-upload-pack; do \
	rm -f "$bindir/$p" && \
	test -n "" && \
	ln -s "git" "$bindir/$p" || \
	{ test -z "1" && \
	  ln "$bindir/git" "$bindir/$p" 2>/dev/null || \
	  ln -s "git" "$bindir/$p" 2>/dev/null || \
	  cp "$bindir/git" "$bindir/$p" || exit; }; \
done && \
for p in git-add git-am git-annotate git-apply git-archive git-bisect--helper git-blame git-branch git-bugreport git-bundle git-cat-file git-check-attr git-check-ignore git-check-mailmap git-check-ref-format git-checkout--worker git-checkout-index git-checkout git-clean git-clone git-column git-commit-graph git-commit-tree git-commit git-config git-count-objects git-credential-cache--daemon git-credential-cache git-credential-store git-credential git-describe git-diff-files git-diff-index git-diff-tree git-diff git-difftool git-env--helper git-fast-export git-fast-import git-fetch-pack git-fetch git-fmt-merge-msg git-for-each-ref git-for-each-repo git-fsck git-gc git-get-tar-commit-id git-grep git-hash-object git-help git-index-pack git-init-db git-interpret-trailers git-log git-ls-files git-ls-remote git-ls-tree git-mailinfo git-mailsplit git-merge-base git-merge-file git-merge-index git-merge-ours git-merge-recursive git-merge-tree git-merge git-mktag git-mktree git-multi-pack-index git-mv git-name-rev git-notes git-pack-objects git-pack-redundant git-pack-refs git-patch-id git-prune-packed git-prune git-pull git-push git-range-diff git-read-tree git-rebase git-receive-pack git-reflog git-remote-ext git-remote-fd git-remote git-repack git-replace git-rerere git-reset git-rev-list git-rev-parse git-revert git-rm git-send-pack git-shortlog git-show-branch git-show-index git-show-ref git-sparse-checkout git-stash git-stripspace git-submodule--helper git-symbolic-ref git-tag git-unpack-file git-unpack-objects git-update-index git-update-ref git-update-server-info git-upload-archive git-upload-pack git-var git-verify-commit git-verify-pack git-verify-tag git-worktree git-write-tree git-cherry git-cherry-pick git-format-patch git-fsck-objects git-init git-maintenance git-merge-subtree git-restore git-show git-stage git-status git-switch git-whatchanged; do \
	rm -f "$execdir/$p" && \
	if test -z ""; \
	then \
		test -n "" && \
		ln -s "$destdir_from_execdir_SQ/bin/git" "$execdir/$p" || \
		{ test -z "1" && \
		  ln "$execdir/git" "$execdir/$p" 2>/dev/null || \
		  ln -s "git" "$execdir/$p" 2>/dev/null || \
		  cp "$execdir/git" "$execdir/$p" || exit; }; \
	fi \
done && \
remote_curl_aliases="git-remote-https git-remote-ftp git-remote-ftps" && \
for p in $remote_curl_aliases; do \
	rm -f "$execdir/$p" && \
	test -n "" && \
	ln -s "git-remote-http" "$execdir/$p" || \
	{ test -z "1" && \
	  ln "$execdir/git-remote-http" "$execdir/$p" 2>/dev/null || \
	  ln -s "git-remote-http" "$execdir/$p" 2>/dev/null || \
	  cp "$execdir/git-remote-http" "$execdir/$p" || exit; } \
done
make: Entering directory '/build/git-2.33.1/contrib/subtree'
make -C ../../ GIT-VERSION-FILE
make[1]: Entering directory '/build/git-2.33.1'
make[1]: 'GIT-VERSION-FILE' is up to date.
make[1]: Leaving directory '/build/git-2.33.1'
install -d -m 755 /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core
install -m 755 git-subtree /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core
make: Leaving directory '/build/git-2.33.1/contrib/subtree'
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1
shrinking /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core/git-sh-i18n--envsubst
shrinking /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core/git-shell
shrinking /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core/git-daemon
shrinking /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core/git-http-backend
shrinking /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core/git
shrinking /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core/git-imap-send
shrinking /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core/git-http-fetch
shrinking /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core/git-remote-http
shrinking /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core/git-http-push
shrinking /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/bin/git
shrinking /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/bin/git-shell
rewriting symlink /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/bash-completion/completions/git to be relative to /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1
rewriting symlink /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/bash-completion/completions/git-prompt.sh to be relative to /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1
rewriting symlink /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/bin/git-http-backend to be relative to /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1
aarch64-unknown-linux-gnu-strip is /nix/store/y86yi4q8myz43m21ck8gzn7d3m96md4p-aarch64-unknown-linux-gnu-stage-final-gcc-debug-wrapper-9.3.0/bin/aarch64-unknown-linux-gnu-strip
stripping (with command aarch64-unknown-linux-gnu-strip and flags -S) in /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec  /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/bin  /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/credential/libsecret 
patching script interpreter paths in /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core/git-gui--askpass: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/libexec/git-core/git-subtree: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/thunderbird-patch-inline/appp.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/diff-highlight/t/t9400-diff-highlight.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/fast-import/git-import.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/git-resurrect.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/workdir/git-new-workdir: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/hooks/post-receive-email: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/hooks/pre-auto-gc-battery: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/git-jump/git-jump: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/mw-to-git/bin-wrapper/git: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/mw-to-git/t/t9362-mw-to-git-utf8.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/mw-to-git/t/t9365-continuing-queries.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/mw-to-git/t/t9363-mw-to-git-export-import.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/mw-to-git/t/t9361-mw-to-git-push-pull.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/mw-to-git/t/t9360-mw-to-git-clone.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/mw-to-git/t/t9364-pull-by-rev.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/mw-to-git/t/install-wiki.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/stats/git-common-hash: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/coverage-diff.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/credential/netrc/t-git-credential-netrc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/credential/netrc/test.git-config-gpg: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/credential/netrc/test.command-option-gpg: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/git-shell-commands/list: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/git-shell-commands/help: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/remotes2config.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/rerere-train.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/vscode/init.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/remote-helpers/git-remote-hg: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/remote-helpers/git-remote-bzr: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1/share/git/contrib/update-unicode/update_unicode.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/sh"
checking for references to /build/ in /nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1...
```

```
nix-store --query --references $(chase result)
/nix/store/kjlml3rd8sw8blqi1wkgbfx2bjbdzj07-glibc-aarch64-unknown-linux-gnu-2.33-56
/nix/store/bbxa005cljysmvjzqfnfqzgiq4fp7l3i-aarch64-unknown-linux-gnu-stage-final-gcc-debug-9.3.0-lib
/nix/store/0xyw980n6mww03b517lf1yhgch3wyfyn-gettext-aarch64-unknown-linux-gnu-0.21
/nix/store/2rgk0ypi7ra9l1g12zbnc098jfh6g2zv-bash-5.1-p8-aarch64-unknown-linux-gnu
/nix/store/szmshb71dn91qdw3rzmvwknf240zjfh6-zlib-1.2.11-aarch64-unknown-linux-gnu
/nix/store/xi2f51w7pd6v492h7mlfc7150abkm00k-openssl-aarch64-unknown-linux-gnu-1.1.1l
/nix/store/4p2axd4aygzn2xk1abzyr82i6krq2h8d-curl-aarch64-unknown-linux-gnu-7.79.1
/nix/store/6vxqmhi5x4xx65001jw1s391my2bwl19-openssh-aarch64-unknown-linux-gnu-8.8p1
/nix/store/dwghygfx35ik4byb50ys194v8fzyfsyx-coreutils-aarch64-unknown-linux-gnu-9.0
/nix/store/iyi89lj4p89pqhcs72xsw7vqiika6v0y-expat-aarch64-unknown-linux-gnu-2.4.1
/nix/store/vrl63vp216r7a4zc8f0g5nk5vdgacvkl-gnugrep-aarch64-unknown-linux-gnu-3.7
/nix/store/zv34l1hgbf3n8jdfgybliw3s0ywcnqhq-gnused-aarch64-unknown-linux-gnu-4.8
/nix/store/2w6lg02b6xn5pcsrmdn246cibmw0pags-git-aarch64-unknown-linux-gnu-2.33.1
```
