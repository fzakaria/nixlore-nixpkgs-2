From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Tue, 01 Mar 2022 01:33:57 +0000
Message-ID: <104457.c1054886919@nixpkgs.nixlore.dev>
In-Reply-To: <104457@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#issuecomment-1054886919
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still fails to build unfortunately :frowning_face:
```
t/lei-convert.t .............. 1/? 
#   Failed test 'got expected emails in Maildir'
#   at t/lei-convert.t line 63.
#          got: '0'
#     expected: '15'
# # converted 15 messages

#   Failed test 'Maildir output matches mboxrd'
#   at t/lei-convert.t line 72.
#     Structures begin differing at:
#          $got->[0] = Does not exist
#     $expected->[0] = PublicInbox::Eml=HASH(0x3384268)

#   Failed test 'mboxrd round-tripped through Maildir w/ flags'
#   at t/lei-convert.t line 79.
#     Structures begin differing at:
#          $got->[0] = PublicInbox::Eml=HASH(0x3505cd0)
#     $expected->[0] = Does not exist

#   Failed test '`seen' flag set in Maildir'
#   at t/lei-convert.t line 125.
#                   '/build/pi-lei-convert-5666-Cu05/lei-daemon/md2/tmp/7b1157a4,621d7780,1650,1'
#     doesn't match '(?^::2,S\z)'

#   Failed test '`seen' flag preserved'
#   at t/lei-convert.t line 127.
#                   ''
#     doesn't match '(?^ms:^Status: RO)'
# Looks like you failed 5 tests of 50.
t/lei-convert.t .............. Dubious, test returned 5 (wstat 1280, 0x500)
Failed 5/50 subtests 
t/lei-daemon.t ............... ok    
t/lei-export-kw.t ............ All 2 subtests passed 
t/lei-externals.t ............ ok     
t/lei-import-http.t .......... ok    
t/lei-import-imap.t .......... ok    
t/lei-import-maildir.t ....... ok    
t/lei-import-nntp.t .......... ok    
t/lei-import.t ............... ok    
t/lei-index.t ................ ok    
t/lei-inspect.t .............. ok   
t/lei-lcat.t ................. ok    
t/lei-p2q.t .................. ok    
t/lei-q-kw.t ................. 1/? Bailout called.  Further testing stopped:  # /build/pi-lei-q-kw-6884-0YKN/lei-daemon/.local/share/lei/store 1/1
FAILED--Further testing stopped: # /build/pi-lei-q-kw-6884-0YKN/lei-daemon/.local/share/lei/store 1/1
make: *** [Makefile:1207: test_dynamic] Error 255
```
Full logs:
```
this derivation will be built:
  /nix/store/d3zmnxij2wjw4iavkmvzkxvmlrd24f8y-perl5.34.0-public-inbox-1.7.0.drv
building '/nix/store/d3zmnxij2wjw4iavkmvzkxvmlrd24f8y-perl5.34.0-public-inbox-1.7.0.drv'...
unpacking sources
unpacking source archive /nix/store/z6h1jlcn8qsrm8225jhi56vm87aj8y7h-public-inbox-1.7.0.tar.gz
source root is public-inbox-1.7.0
setting SOURCE_DATE_EPOCH to timestamp 1636012307 of file public-inbox-1.7.0/xt/stress-sharedkv.t
patching sources
configuring
patching ./t/index-git-times.t...
patching ./t/lei-import-imap.t...
patching ./t/shared_kv.t...
patching ./t/inbox_idle.t...
patching ./t/mbox_reader.t...
patching ./t/psgi_multipart_not.t...
patching ./t/kqnotify.t...
patching ./t/lei_dedupe.t...
patching ./t/mime.t...
patching ./t/psgi_search.t...
patching ./t/uri_nntps.t...
patching ./t/altid.t...
patching ./t/lei-auto-watch.t...
patching ./t/eml_content_disposition.t...
patching ./t/lei-tag.t...
patching ./t/dir_idle.t...
patching ./t/lei-externals.t...
patching ./t/thread-index-gap.t...
patching ./t/lei-import-maildir.t...
patching ./t/cmd_ipc.t...
patching ./t/indexlevels-mirror.t...
patching ./t/imapd-tls.t...
patching ./t/nntpd.t...
patching ./t/lei-daemon.t...
patching ./t/lei-export-kw.t...
patching ./t/www_altid.t...
patching ./t/mbox_lock.t...
patching ./t/imap_searchqp.t...
patching ./t/httpd.t...
patching ./t/edit.t...
patching ./t/lei-q-thread.t...
patching ./t/lei_saved_search.t...
patching ./t/solver_git.t...
patching ./t/psgi_attach.t...
patching ./t/lei_xsearch.t...
patching ./t/lei_overview.t...
patching ./t/lei-p2q.t...
patching ./t/altid_v2.t...
patching ./t/ipc.t...
patching ./t/imap.t...
patching ./t/main-bin/spamc...
patching ./t/idx_stack.t...
patching ./t/reply.t...
patching ./t/search-thr-index.t...
patching ./t/psgi_v2.t...
patching ./t/psgi_scan_all.t...
patching ./t/mdir_reader.t...
patching ./t/imapd.t...
patching ./t/extindex-psgi.t...
patching ./t/lei-import-nntp.t...
patching ./t/lei-q-save.t...
patching ./t/lei-lcat.t...
patching ./t/git-http-backend.psgi...
patching ./t/check-www-inbox.perl...
patching ./t/xcpdb-reshard.t...
patching ./t/plack.t...
patching ./t/lei-inspect.t...
patching ./t/lei_external.t...
patching ./t/lei_to_mail.t...
patching ./t/nntpd-tls.t...
patching ./t/gcf2_client.t...
patching ./t/v2dupindex.t...
patching ./t/lei_mail_sync.t...
patching ./t/lei-import.t...
patching ./t/lei-refresh-mail-sync.t...
patching ./t/www_listing.t...
patching ./t/lei-convert.t...
patching ./t/lei-mirror.t...
patching ./t/psgi_bad_mids.t...
patching ./t/run.perl...
patching ./t/net_reader-imap.t...
patching ./t/eml_content_type.t...
patching ./t/nodatacow.t...
patching ./t/on_destroy.t...
patching ./t/admin.t...
patching ./t/lei-up.t...
patching ./t/fail-bin/spamc...
patching ./t/lei-index.t...
patching ./t/cgi.t...
patching ./t/rename_noreplace.t...
patching ./t/lei_store.t...
patching ./t/lei-q-remote-import.t...
patching ./t/lei-watch.t...
patching ./t/hl_mod.t...
patching ./t/fake_inotify.t...
patching ./t/gcf2.t...
patching ./t/extsearch.t...
patching ./t/content_hash.t...
patching ./t/lei_lcat.t...
patching ./t/lei.t...
patching ./t/uri_imap.t...
patching ./t/epoll.t...
patching ./t/lei-sigpipe.t...
patching ./t/lei-import-http.t...
patching ./t/lei-q-kw.t...
patching ./t/miscsearch.t...
patching ./t/eml.t...
patching ./t/psgi_mount.t...
patching ./t/convert-compact.t...
patching ./t/feed.t...
patching ./Makefile.PL...
patching ./xt/over-fsck.perl...
patching ./xt/perf-obfuscate.t...
patching ./xt/mem-msgview.t...
patching ./xt/create-many-inboxes.t...
patching ./xt/net_nntp_socks.t...
patching ./xt/git_async_cmp.t...
patching ./xt/eml_check_limits.t...
patching ./xt/imapd-validate.t...
patching ./xt/net_writer-imap.t...
patching ./xt/solver.t...
patching ./xt/mem-imapd-tls.t...
patching ./xt/lei-onion-convert.t...
patching ./xt/perf-msgview.t...
patching ./xt/cmp-msgview.t...
patching ./xt/imapd-mbsync-oimap.t...
patching ./xt/msgtime_cmp.t...
patching ./xt/httpd-async-stream.t...
patching ./xt/lei-auth-fail.t...
patching ./xt/eml_octet-stream.t...
patching ./xt/cmp-msgstr.t...
patching ./scripts/import_maildir...
patching ./scripts/ssoma-replay...
patching ./scripts/report-spam...
patching ./scripts/import_slrnspool...
patching ./scripts/dupe-finder...
patching ./scripts/import_vger_from_mbox...
patching ./scripts/edit-sa-prefs...
patching ./scripts/dc-dlvr...
patching ./scripts/slrnspool2maildir...
patching ./scripts/xhdr-num2mid...
patching ./certs/create-certs.perl...
patching ./script/public-inbox-nntpd...
patching ./script/public-inbox.cgi...
patching ./script/public-inbox-purge...
patching ./script/public-inbox-edit...
patching ./script/public-inbox-imapd...
patching ./script/public-inbox-watch...
patching ./script/public-inbox-extindex...
patching ./script/public-inbox-index...
patching ./script/public-inbox-convert...
patching ./script/public-inbox-init...
patching ./script/public-inbox-compact...
patching ./script/public-inbox-clone...
patching ./script/public-inbox-httpd...
patching ./script/public-inbox-fetch...
patching ./script/public-inbox-learn...
patching ./script/public-inbox-mda...
patching ./script/lei...
patching ./script/public-inbox-xcpdb...
patching ./examples/unsubscribe.milter...
patching ./examples/newswww.psgi...
patching ./examples/cgi-webrick.rb...
patching ./examples/unsubscribe.psgi...
patching ./examples/highlight.psgi...
patching ./examples/public-inbox.psgi...
patching ./examples/grok-pull.post_update_hook.sh...
patching ./examples/cgit.psgi...
patching ./lei.sh...
patching ./ci/deps.perl...
patching ./ci/profiles.sh...
patching ./ci/run.sh...
patching ./Documentation/common.perl...
patching ./Documentation/mknews.perl...
patching ./Documentation/standards.perl...
patching ./Documentation/txt2pre...
patching ./version-gen.perl...
Checking if your kit is complete...
Warning: the following files are missing in your kit:
        Documentation/RelNotes/v1.7.0.wip
Please inform the author.
Generating a Unix-style Makefile
Writing Makefile for PublicInbox
Writing MYMETA.yml and MYMETA.json
no configure script, doing nothing
building
build flags: SHELL=/nix/store/pbfraw351mksnkp2ni9c4rkc9cpp89iv-bash-5.1-p12/bin/bash
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
VERSION=1.7.0 "/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -w ./version-gen.perl
cp lib/PublicInbox/Address.pm blib/lib/PublicInbox/Address.pm
cp lib/PublicInbox.pm blib/lib/PublicInbox.pm
cp lib/PublicInbox/ConfigIter.pm blib/lib/PublicInbox/ConfigIter.pm
cp lib/PublicInbox/EmlContentFoo.pm blib/lib/PublicInbox/EmlContentFoo.pm
cp lib/PublicInbox/Filter/Vger.pm blib/lib/PublicInbox/Filter/Vger.pm
cp lib/PublicInbox/Filter/Gmane.pm blib/lib/PublicInbox/Filter/Gmane.pm
cp lib/PublicInbox/ExtSearchIdx.pm blib/lib/PublicInbox/ExtSearchIdx.pm
cp lib/PublicInbox/Filter/Mirror.pm blib/lib/PublicInbox/Filter/Mirror.pm
cp lib/PublicInbox/Filter/RubyLang.pm blib/lib/PublicInbox/Filter/RubyLang.pm
cp lib/PublicInbox/CompressNoop.pm blib/lib/PublicInbox/CompressNoop.pm
cp lib/PublicInbox/Config.pm blib/lib/PublicInbox/Config.pm
cp lib/PublicInbox/Admin.pm blib/lib/PublicInbox/Admin.pm
cp lib/PublicInbox/EOFpipe.pm blib/lib/PublicInbox/EOFpipe.pm
cp lib/PublicInbox/DSKQXS.pm blib/lib/PublicInbox/DSKQXS.pm
cp lib/PublicInbox/ContentHash.pm blib/lib/PublicInbox/ContentHash.pm
cp lib/PublicInbox/AltId.pm blib/lib/PublicInbox/AltId.pm
cp lib/PublicInbox/CmdIPC4.pm blib/lib/PublicInbox/CmdIPC4.pm
cp lib/PublicInbox/Filter/Base.pm blib/lib/PublicInbox/Filter/Base.pm
cp lib/PublicInbox/Cgit.pm blib/lib/PublicInbox/Cgit.pm
cp lib/PublicInbox/Fetch.pm blib/lib/PublicInbox/Fetch.pm
cp lib/PublicInbox/FakeInotify.pm blib/lib/PublicInbox/FakeInotify.pm
cp lib/PublicInbox/Gcf2.pm blib/lib/PublicInbox/Gcf2.pm
cp lib/PublicInbox/Filter/SubjectTag.pm blib/lib/PublicInbox/Filter/SubjectTag.pm
cp lib/PublicInbox/AddressPP.pm blib/lib/PublicInbox/AddressPP.pm
cp lib/PublicInbox/Daemon.pm blib/lib/PublicInbox/Daemon.pm
cp lib/PublicInbox/DSPoll.pm blib/lib/PublicInbox/DSPoll.pm
cp lib/PublicInbox/AutoReap.pm blib/lib/PublicInbox/AutoReap.pm
cp lib/PublicInbox/DirIdle.pm blib/lib/PublicInbox/DirIdle.pm
cp lib/PublicInbox/ExtSearch.pm blib/lib/PublicInbox/ExtSearch.pm
cp lib/PublicInbox/Eml.pm blib/lib/PublicInbox/Eml.pm
cp lib/PublicInbox/DS.pm blib/lib/PublicInbox/DS.pm
cp lib/PublicInbox/Emergency.pm blib/lib/PublicInbox/Emergency.pm
cp lib/PublicInbox/FakeImport.pm blib/lib/PublicInbox/FakeImport.pm
cp lib/PublicInbox/Feed.pm blib/lib/PublicInbox/Feed.pm
cp lib/PublicInbox/AdminEdit.pm blib/lib/PublicInbox/AdminEdit.pm
cp lib/PublicInbox/DummyInbox.pm blib/lib/PublicInbox/DummyInbox.pm
cp lib/PublicInbox/ExtMsg.pm blib/lib/PublicInbox/ExtMsg.pm
cp lib/PublicInbox/LeiConfig.pm blib/lib/PublicInbox/LeiConfig.pm
cp lib/PublicInbox/IMAPClient.pm blib/lib/PublicInbox/IMAPClient.pm
cp lib/PublicInbox/LeiAuth.pm blib/lib/PublicInbox/LeiAuth.pm
cp lib/PublicInbox/GzipFilter.pm blib/lib/PublicInbox/GzipFilter.pm
cp lib/PublicInbox/IMAPD.pm blib/lib/PublicInbox/IMAPD.pm
cp lib/PublicInbox/GitCredential.pm blib/lib/PublicInbox/GitCredential.pm
cp lib/PublicInbox/Import.pm blib/lib/PublicInbox/Import.pm
cp lib/PublicInbox/GetlineBody.pm blib/lib/PublicInbox/GetlineBody.pm
cp lib/PublicInbox/InboxIdle.pm blib/lib/PublicInbox/InboxIdle.pm
cp lib/PublicInbox/LeiALE.pm blib/lib/PublicInbox/LeiALE.pm
cp lib/PublicInbox/KQNotify.pm blib/lib/PublicInbox/KQNotify.pm
cp lib/PublicInbox/LI2Wrap.pm blib/lib/PublicInbox/LI2Wrap.pm
cp lib/PublicInbox/GitHTTPBackend.pm blib/lib/PublicInbox/GitHTTPBackend.pm
cp lib/PublicInbox/Inbox.pm blib/lib/PublicInbox/Inbox.pm
cp lib/PublicInbox/Git.pm blib/lib/PublicInbox/Git.pm
cp lib/PublicInbox/IMAPsearchqp.pm blib/lib/PublicInbox/IMAPsearchqp.pm
cp lib/PublicInbox/LeiBlob.pm blib/lib/PublicInbox/LeiBlob.pm
cp lib/PublicInbox/HTTPD.pm blib/lib/PublicInbox/HTTPD.pm
cp lib/PublicInbox/HlMod.pm blib/lib/PublicInbox/HlMod.pm
cp lib/PublicInbox/IMAPdeflate.pm blib/lib/PublicInbox/IMAPdeflate.pm
cp lib/PublicInbox/Isearch.pm blib/lib/PublicInbox/Isearch.pm
cp lib/PublicInbox/Gcf2Client.pm blib/lib/PublicInbox/Gcf2Client.pm
cp lib/PublicInbox/Hval.pm blib/lib/PublicInbox/Hval.pm
cp lib/PublicInbox/InboxWritable.pm blib/lib/PublicInbox/InboxWritable.pm
cp lib/PublicInbox/LeiAddExternal.pm blib/lib/PublicInbox/LeiAddExternal.pm
cp lib/PublicInbox/IdxStack.pm blib/lib/PublicInbox/IdxStack.pm
cp lib/PublicInbox/HTTP.pm blib/lib/PublicInbox/HTTP.pm
cp lib/PublicInbox/LeiConvert.pm blib/lib/PublicInbox/LeiConvert.pm
cp lib/PublicInbox/LeiAddWatch.pm blib/lib/PublicInbox/LeiAddWatch.pm
cp lib/PublicInbox/In2Tie.pm blib/lib/PublicInbox/In2Tie.pm
cp lib/PublicInbox/GitAsyncCat.pm blib/lib/PublicInbox/GitAsyncCat.pm
cp lib/PublicInbox/InputPipe.pm blib/lib/PublicInbox/InputPipe.pm
cp lib/PublicInbox/HTTPD/Async.pm blib/lib/PublicInbox/HTTPD/Async.pm
cp lib/PublicInbox/IMAP.pm blib/lib/PublicInbox/IMAP.pm
cp lib/PublicInbox/IMAPTracker.pm blib/lib/PublicInbox/IMAPTracker.pm
cp lib/PublicInbox/LEI.pm blib/lib/PublicInbox/LEI.pm
cp lib/PublicInbox/IPC.pm blib/lib/PublicInbox/IPC.pm
cp lib/PublicInbox/LeiMailDiff.pm blib/lib/PublicInbox/LeiMailDiff.pm
cp lib/PublicInbox/LeiMailSync.pm blib/lib/PublicInbox/LeiMailSync.pm
cp lib/PublicInbox/LeiForgetSearch.pm blib/lib/PublicInbox/LeiForgetSearch.pm
cp lib/PublicInbox/LeiPmdir.pm blib/lib/PublicInbox/LeiPmdir.pm
cp lib/PublicInbox/LeiRemote.pm blib/lib/PublicInbox/LeiRemote.pm
cp lib/PublicInbox/LeiLsWatch.pm blib/lib/PublicInbox/LeiLsWatch.pm
cp lib/PublicInbox/LeiRm.pm blib/lib/PublicInbox/LeiRm.pm
cp lib/PublicInbox/LeiLsLabel.pm blib/lib/PublicInbox/LeiLsLabel.pm
cp lib/PublicInbox/LeiQuery.pm blib/lib/PublicInbox/LeiQuery.pm
cp lib/PublicInbox/LeiLsMailSync.pm blib/lib/PublicInbox/LeiLsMailSync.pm
cp lib/PublicInbox/LeiOverview.pm blib/lib/PublicInbox/LeiOverview.pm
cp lib/PublicInbox/LeiHelp.pm blib/lib/PublicInbox/LeiHelp.pm
cp lib/PublicInbox/LeiLcat.pm blib/lib/PublicInbox/LeiLcat.pm
cp lib/PublicInbox/LeiEditSearch.pm blib/lib/PublicInbox/LeiEditSearch.pm
cp lib/PublicInbox/LeiExportKw.pm blib/lib/PublicInbox/LeiExportKw.pm
cp lib/PublicInbox/LeiForgetExternal.pm blib/lib/PublicInbox/LeiForgetExternal.pm
cp lib/PublicInbox/LeiRefreshMailSync.pm blib/lib/PublicInbox/LeiRefreshMailSync.pm
cp lib/PublicInbox/LeiImport.pm blib/lib/PublicInbox/LeiImport.pm
cp lib/PublicInbox/LeiNoteEvent.pm blib/lib/PublicInbox/LeiNoteEvent.pm
cp lib/PublicInbox/LeiForgetMailSync.pm blib/lib/PublicInbox/LeiForgetMailSync.pm
cp lib/PublicInbox/LeiLsSearch.pm blib/lib/PublicInbox/LeiLsSearch.pm
cp lib/PublicInbox/LeiFinmsg.pm blib/lib/PublicInbox/LeiFinmsg.pm
cp lib/PublicInbox/LeiMirror.pm blib/lib/PublicInbox/LeiMirror.pm
cp lib/PublicInbox/LeiImportKw.pm blib/lib/PublicInbox/LeiImportKw.pm
cp lib/PublicInbox/LeiExternal.pm blib/lib/PublicInbox/LeiExternal.pm
cp lib/PublicInbox/LeiInit.pm blib/lib/PublicInbox/LeiInit.pm
cp lib/PublicInbox/LeiLsExternal.pm blib/lib/PublicInbox/LeiLsExternal.pm
cp lib/PublicInbox/LeiRediff.pm blib/lib/PublicInbox/LeiRediff.pm
cp lib/PublicInbox/LeiCurl.pm blib/lib/PublicInbox/LeiCurl.pm
cp lib/PublicInbox/LeiInspect.pm blib/lib/PublicInbox/LeiInspect.pm
cp lib/PublicInbox/LeiDedupe.pm blib/lib/PublicInbox/LeiDedupe.pm
cp lib/PublicInbox/LeiInput.pm blib/lib/PublicInbox/LeiInput.pm
cp lib/PublicInbox/LeiIndex.pm blib/lib/PublicInbox/LeiIndex.pm
cp lib/PublicInbox/LeiLsMailSource.pm blib/lib/PublicInbox/LeiLsMailSource.pm
cp lib/PublicInbox/LeiP2q.pm blib/lib/PublicInbox/LeiP2q.pm
cp lib/PublicInbox/MboxReader.pm blib/lib/PublicInbox/MboxReader.pm
cp lib/PublicInbox/LeiSucks.pm blib/lib/PublicInbox/LeiSucks.pm
cp lib/PublicInbox/LeiSavedSearch.pm blib/lib/PublicInbox/LeiSavedSearch.pm
cp lib/PublicInbox/NetReader.pm blib/lib/PublicInbox/NetReader.pm
cp lib/PublicInbox/LeiViewText.pm blib/lib/PublicInbox/LeiViewText.pm
cp lib/PublicInbox/Lock.pm blib/lib/PublicInbox/Lock.pm
cp lib/PublicInbox/Linkify.pm blib/lib/PublicInbox/Linkify.pm
cp lib/PublicInbox/NNTPdeflate.pm blib/lib/PublicInbox/NNTPdeflate.pm
cp lib/PublicInbox/LeiSelfSocket.pm blib/lib/PublicInbox/LeiSelfSocket.pm
cp lib/PublicInbox/MDA.pm blib/lib/PublicInbox/MDA.pm
cp lib/PublicInbox/MiscIdx.pm blib/lib/PublicInbox/MiscIdx.pm
cp lib/PublicInbox/MboxLock.pm blib/lib/PublicInbox/MboxLock.pm
cp lib/PublicInbox/LeiXSearch.pm blib/lib/PublicInbox/LeiXSearch.pm
cp lib/PublicInbox/NetWriter.pm blib/lib/PublicInbox/NetWriter.pm
cp lib/PublicInbox/Msgmap.pm blib/lib/PublicInbox/Msgmap.pm
cp lib/PublicInbox/NNTP.pm blib/lib/PublicInbox/NNTP.pm
cp lib/PublicInbox/LeiRmWatch.pm blib/lib/PublicInbox/LeiRmWatch.pm
cp lib/PublicInbox/LeiWatch.pm blib/lib/PublicInbox/LeiWatch.pm
cp lib/PublicInbox/LeiStore.pm blib/lib/PublicInbox/LeiStore.pm
cp lib/PublicInbox/MID.pm blib/lib/PublicInbox/MID.pm
cp lib/PublicInbox/MsgIter.pm blib/lib/PublicInbox/MsgIter.pm
cp lib/PublicInbox/Listener.pm blib/lib/PublicInbox/Listener.pm
cp lib/PublicInbox/Mbox.pm blib/lib/PublicInbox/Mbox.pm
cp lib/PublicInbox/MdirReader.pm blib/lib/PublicInbox/MdirReader.pm
cp lib/PublicInbox/NNTPD.pm blib/lib/PublicInbox/NNTPD.pm
cp lib/PublicInbox/LeiSearch.pm blib/lib/PublicInbox/LeiSearch.pm
cp lib/PublicInbox/LeiStoreErr.pm blib/lib/PublicInbox/LeiStoreErr.pm
cp lib/PublicInbox/MiscSearch.pm blib/lib/PublicInbox/MiscSearch.pm
cp lib/PublicInbox/ManifestJsGz.pm blib/lib/PublicInbox/ManifestJsGz.pm
cp lib/PublicInbox/MultiGit.pm blib/lib/PublicInbox/MultiGit.pm
cp lib/PublicInbox/LeiToMail.pm blib/lib/PublicInbox/LeiToMail.pm
cp lib/PublicInbox/MboxGz.pm blib/lib/PublicInbox/MboxGz.pm
cp lib/PublicInbox/LeiUp.pm blib/lib/PublicInbox/LeiUp.pm
cp lib/PublicInbox/NDC_PP.pm blib/lib/PublicInbox/NDC_PP.pm
cp lib/PublicInbox/MsgTime.pm blib/lib/PublicInbox/MsgTime.pm
cp lib/PublicInbox/NetNNTPSocks.pm blib/lib/PublicInbox/NetNNTPSocks.pm
cp lib/PublicInbox/MIME.pm blib/lib/PublicInbox/MIME.pm
cp lib/PublicInbox/LeiTag.pm blib/lib/PublicInbox/LeiTag.pm
cp lib/PublicInbox/Tmpfile.pm blib/lib/PublicInbox/Tmpfile.pm
cp lib/PublicInbox/SearchIdxShard.pm blib/lib/PublicInbox/SearchIdxShard.pm
cp lib/PublicInbox/Spamcheck.pm blib/lib/PublicInbox/Spamcheck.pm
cp lib/PublicInbox/Over.pm blib/lib/PublicInbox/Over.pm
cp lib/PublicInbox/SearchThread.pm blib/lib/PublicInbox/SearchThread.pm
cp lib/PublicInbox/V2Writable.pm blib/lib/PublicInbox/V2Writable.pm
cp lib/PublicInbox/NewsWWW.pm blib/lib/PublicInbox/NewsWWW.pm
cp lib/PublicInbox/Qspawn.pm blib/lib/PublicInbox/Qspawn.pm
cp lib/PublicInbox/SearchQuery.pm blib/lib/PublicInbox/SearchQuery.pm
cp lib/PublicInbox/Smsg.pm blib/lib/PublicInbox/Smsg.pm
cp lib/PublicInbox/View.pm blib/lib/PublicInbox/View.pm
cp lib/PublicInbox/ViewVCS.pm blib/lib/PublicInbox/ViewVCS.pm
cp lib/PublicInbox/OverIdx.pm blib/lib/PublicInbox/OverIdx.pm
cp lib/PublicInbox/OnDestroy.pm blib/lib/PublicInbox/OnDestroy.pm
cp lib/PublicInbox/Sigfd.pm blib/lib/PublicInbox/Sigfd.pm
cp lib/PublicInbox/Unsubscribe.pm blib/lib/PublicInbox/Unsubscribe.pm
cp lib/PublicInbox/SearchIdx.pm blib/lib/PublicInbox/SearchIdx.pm
cp lib/PublicInbox/URIimap.pm blib/lib/PublicInbox/URIimap.pm
cp lib/PublicInbox/SaPlugin/ListMirror.pod blib/lib/PublicInbox/SaPlugin/ListMirror.pod
cp lib/PublicInbox/Reply.pm blib/lib/PublicInbox/Reply.pm
cp lib/PublicInbox/UserContent.pm blib/lib/PublicInbox/UserContent.pm
cp lib/PublicInbox/TLS.pm blib/lib/PublicInbox/TLS.pm
cp lib/PublicInbox/PktOp.pm blib/lib/PublicInbox/PktOp.pm
cp lib/PublicInbox/WQWorker.pm blib/lib/PublicInbox/WQWorker.pm
cp lib/PublicInbox/SearchView.pm blib/lib/PublicInbox/SearchView.pm
cp lib/PublicInbox/SpawnPP.pm blib/lib/PublicInbox/SpawnPP.pm
cp lib/PublicInbox/URInntps.pm blib/lib/PublicInbox/URInntps.pm
cp lib/PublicInbox/SolverGit.pm blib/lib/PublicInbox/SolverGit.pm
cp lib/PublicInbox/SharedKV.pm blib/lib/PublicInbox/SharedKV.pm
cp lib/PublicInbox/Spamcheck/Spamc.pm blib/lib/PublicInbox/Spamcheck/Spamc.pm
cp lib/PublicInbox/Syscall.pm blib/lib/PublicInbox/Syscall.pm
cp lib/PublicInbox/Search.pm blib/lib/PublicInbox/Search.pm
cp lib/PublicInbox/ProcessPipe.pm blib/lib/PublicInbox/ProcessPipe.pm
cp lib/PublicInbox/SaPlugin/ListMirror.pm blib/lib/PublicInbox/SaPlugin/ListMirror.pm
cp lib/PublicInbox/TestCommon.pm blib/lib/PublicInbox/TestCommon.pm
cp lib/PublicInbox/ViewDiff.pm blib/lib/PublicInbox/ViewDiff.pm
cp lib/PublicInbox/Spawn.pm blib/lib/PublicInbox/Spawn.pm
cp lib/PublicInbox/WwwStatic.pm blib/lib/PublicInbox/WwwStatic.pm
cp lib/PublicInbox/WwwAttach.pm blib/lib/PublicInbox/WwwAttach.pm
cp lib/PublicInbox/WwwAtomStream.pm blib/lib/PublicInbox/WwwAtomStream.pm
cp lib/PublicInbox/Xapcmd.pm blib/lib/PublicInbox/Xapcmd.pm
cp lib/PublicInbox/WwwAltId.pm blib/lib/PublicInbox/WwwAltId.pm
cp lib/PublicInbox/Watch.pm blib/lib/PublicInbox/Watch.pm
cp lib/PublicInbox/WwwText.pm blib/lib/PublicInbox/WwwText.pm
cp lib/PublicInbox/WwwListing.pm blib/lib/PublicInbox/WwwListing.pm
cp lib/PublicInbox/WWW.pod blib/lib/PublicInbox/WWW.pod
cp lib/PublicInbox/WwwStream.pm blib/lib/PublicInbox/WwwStream.pm
cp lib/PublicInbox/WWW.pm blib/lib/PublicInbox/WWW.pm
cp lib/PublicInbox/WwwHighlight.pm blib/lib/PublicInbox/WwwHighlight.pm
cp lib/PublicInbox/gcf2_libgit2.h blib/lib/PublicInbox/gcf2_libgit2.h
cp script/lei blib/script/lei
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/lei
cp script/public-inbox-clone blib/script/public-inbox-clone
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-clone
cp script/public-inbox-compact blib/script/public-inbox-compact
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-compact
cp script/public-inbox-convert blib/script/public-inbox-convert
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-convert
cp script/public-inbox-edit blib/script/public-inbox-edit
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-edit
cp script/public-inbox-extindex blib/script/public-inbox-extindex
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-extindex
cp script/public-inbox-fetch blib/script/public-inbox-fetch
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-fetch
cp script/public-inbox-httpd blib/script/public-inbox-httpd
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-httpd
cp script/public-inbox-imapd blib/script/public-inbox-imapd
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-imapd
cp script/public-inbox-index blib/script/public-inbox-index
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-index
cp script/public-inbox-init blib/script/public-inbox-init
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-init
cp script/public-inbox-learn blib/script/public-inbox-learn
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-learn
cp script/public-inbox-mda blib/script/public-inbox-mda
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-mda
cp script/public-inbox-nntpd blib/script/public-inbox-nntpd
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-nntpd
cp script/public-inbox-purge blib/script/public-inbox-purge
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-purge
cp script/public-inbox-watch blib/script/public-inbox-watch
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-watch
cp script/public-inbox-xcpdb blib/script/public-inbox-xcpdb
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-xcpdb
cp script/public-inbox.cgi blib/script/public-inbox.cgi
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox.cgi
Manifying 4 pod documents
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-add-external.pod lei-add-external.1
  lei-add-external.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-add-watch.pod lei-add-watch.1
  lei-add-watch.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-blob.pod lei-blob.1
  lei-blob.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-config.pod lei-config.1
  lei-config.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-convert.pod lei-convert.1
  lei-convert.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-daemon-kill.pod lei-daemon-kill.1
  lei-daemon-kill.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-daemon-pid.pod lei-daemon-pid.1
  lei-daemon-pid.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-edit-search.pod lei-edit-search.1
  lei-edit-search.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-export-kw.pod lei-export-kw.1
  lei-export-kw.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-forget-external.pod lei-forget-external.1
  lei-forget-external.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-forget-mail-sync.pod lei-forget-mail-sync.1
  lei-forget-mail-sync.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-forget-search.pod lei-forget-search.1
  lei-forget-search.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-import.pod lei-import.1
  lei-import.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-index.pod lei-index.1
  lei-index.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-init.pod lei-init.1
  lei-init.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-inspect.pod lei-inspect.1
  lei-inspect.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-lcat.pod lei-lcat.1
  lei-lcat.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-ls-external.pod lei-ls-external.1
  lei-ls-external.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-ls-label.pod lei-ls-label.1
  lei-ls-label.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-ls-mail-source.pod lei-ls-mail-source.1
  lei-ls-mail-source.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-ls-mail-sync.pod lei-ls-mail-sync.1
  lei-ls-mail-sync.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-ls-search.pod lei-ls-search.1
  lei-ls-search.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-ls-watch.pod lei-ls-watch.1
  lei-ls-watch.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-mail-diff.pod lei-mail-diff.1
  lei-mail-diff.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-p2q.pod lei-p2q.1
  lei-p2q.1
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -I lib -w Documentation/common.perl Documentation/lei-q.pod
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-q.pod lei-q.1
  lei-q.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-rediff.pod lei-rediff.1
  lei-rediff.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-refresh-mail-sync.pod lei-refresh-mail-sync.1
  lei-refresh-mail-sync.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-rm-watch.pod lei-rm-watch.1
  lei-rm-watch.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-rm.pod lei-rm.1
  lei-rm.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-tag.pod lei-tag.1
  lei-tag.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei-up.pod lei-up.1
  lei-up.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/lei.pod lei.1
  lei.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/public-inbox-clone.pod public-inbox-clone.1
  public-inbox-clone.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/public-inbox-compact.pod public-inbox-compact.1
  public-inbox-compact.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/public-inbox-convert.pod public-inbox-convert.1
  public-inbox-convert.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/public-inbox-edit.pod public-inbox-edit.1
  public-inbox-edit.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/public-inbox-extindex.pod public-inbox-extindex.1
  public-inbox-extindex.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/public-inbox-fetch.pod public-inbox-fetch.1
  public-inbox-fetch.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/public-inbox-httpd.pod public-inbox-httpd.1
  public-inbox-httpd.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/public-inbox-imapd.pod public-inbox-imapd.1
  public-inbox-imapd.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/public-inbox-index.pod public-inbox-index.1
  public-inbox-index.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/public-inbox-init.pod public-inbox-init.1
  public-inbox-init.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/public-inbox-learn.pod public-inbox-learn.1
  public-inbox-learn.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/public-inbox-mda.pod public-inbox-mda.1
  public-inbox-mda.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/public-inbox-nntpd.pod public-inbox-nntpd.1
  public-inbox-nntpd.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/public-inbox-purge.pod public-inbox-purge.1
  public-inbox-purge.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/public-inbox-watch.pod public-inbox-watch.1
  public-inbox-watch.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/public-inbox-xcpdb.pod public-inbox-xcpdb.1
  public-inbox-xcpdb.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s1 Documentation/public-inbox.cgi.pod public-inbox.cgi.1
  public-inbox.cgi.1
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s5 Documentation/lei-mail-formats.pod lei-mail-formats.5
  lei-mail-formats.5
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s5 Documentation/lei-store-format.pod lei-store-format.5
  lei-store-format.5
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s5 Documentation/public-inbox-config.pod public-inbox-config.5
  public-inbox-config.5
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s5 Documentation/public-inbox-extindex-format.pod public-inbox-extindex-format.5
  public-inbox-extindex-format.5
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s5 Documentation/public-inbox-v1-format.pod public-inbox-v1-format.5
  public-inbox-v1-format.5
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s5 Documentation/public-inbox-v2-format.pod public-inbox-v2-format.5
  public-inbox-v2-format.5
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s7 Documentation/lei-mail-sync-overview.pod lei-mail-sync-overview.7
  lei-mail-sync-overview.7
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s7 Documentation/lei-overview.pod lei-overview.7
  lei-overview.7
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s7 Documentation/lei-security.pod lei-security.7
  lei-security.7
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s7 Documentation/public-inbox-glossary.pod public-inbox-glossary.7
  public-inbox-glossary.7
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s7 Documentation/public-inbox-overview.pod public-inbox-overview.7
  public-inbox-overview.7
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s7 Documentation/public-inbox-tuning.pod public-inbox-tuning.7
  public-inbox-tuning.7
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s8 Documentation/lei-daemon.pod lei-daemon.8
  lei-daemon.8
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s8 Documentation/public-inbox-daemon.pod public-inbox-daemon.8
  public-inbox-daemon.8
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-add-external.1 >Documentation/lei-add-external.txt+
troff: <standard input>:238: warning [p 2, 0.7i]: can't break line
touch -r Documentation/lei-add-external.pod Documentation/lei-add-external.txt+
mv Documentation/lei-add-external.txt+ Documentation/lei-add-external.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-add-watch.1 >Documentation/lei-add-watch.txt+
troff: <standard input>:160: warning [p 1, 3.8i]: can't break line
touch -r Documentation/lei-add-watch.pod Documentation/lei-add-watch.txt+
mv Documentation/lei-add-watch.txt+ Documentation/lei-add-watch.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-blob.1 >Documentation/lei-blob.txt+
troff: <standard input>:228: warning [p 2, 0.0i]: can't break line
touch -r Documentation/lei-blob.pod Documentation/lei-blob.txt+
mv Documentation/lei-blob.txt+ Documentation/lei-blob.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-config.1 >Documentation/lei-config.txt+
troff: <standard input>:241: warning [p 2, 3.5i]: can't break line
touch -r Documentation/lei-config.pod Documentation/lei-config.txt+
mv Documentation/lei-config.txt+ Documentation/lei-config.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-convert.1 >Documentation/lei-convert.txt+
troff: <standard input>:191: warning [p 1, 7.0i]: can't break line
touch -r Documentation/lei-convert.pod Documentation/lei-convert.txt+
mv Documentation/lei-convert.txt+ Documentation/lei-convert.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-daemon-kill.1 >Documentation/lei-daemon-kill.txt+
troff: <standard input>:168: warning [p 1, 4.7i]: can't break line
touch -r Documentation/lei-daemon-kill.pod Documentation/lei-daemon-kill.txt+
mv Documentation/lei-daemon-kill.txt+ Documentation/lei-daemon-kill.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-daemon-pid.1 >Documentation/lei-daemon-pid.txt+
troff: <standard input>:154: warning [p 1, 2.8i]: can't break line
touch -r Documentation/lei-daemon-pid.pod Documentation/lei-daemon-pid.txt+
mv Documentation/lei-daemon-pid.txt+ Documentation/lei-daemon-pid.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-daemon.8 >Documentation/lei-daemon.txt+
troff: <standard input>:184: warning [p 1, 7.7i]: can't break line
touch -r Documentation/lei-daemon.pod Documentation/lei-daemon.txt+
mv Documentation/lei-daemon.txt+ Documentation/lei-daemon.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-edit-search.1 >Documentation/lei-edit-search.txt+
troff: <standard input>:154: warning [p 1, 2.8i]: can't break line
touch -r Documentation/lei-edit-search.pod Documentation/lei-edit-search.txt+
mv Documentation/lei-edit-search.txt+ Documentation/lei-edit-search.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-export-kw.1 >Documentation/lei-export-kw.txt+
troff: <standard input>:174: warning [p 1, 5.8i]: can't break line
touch -r Documentation/lei-export-kw.pod Documentation/lei-export-kw.txt+
mv Documentation/lei-export-kw.txt+ Documentation/lei-export-kw.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-forget-external.1 >Documentation/lei-forget-external.txt+
troff: <standard input>:165: warning [p 1, 4.0i]: can't break line
touch -r Documentation/lei-forget-external.pod Documentation/lei-forget-external.txt+
mv Documentation/lei-forget-external.txt+ Documentation/lei-forget-external.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-forget-mail-sync.1 >Documentation/lei-forget-mail-sync.txt+
troff: <standard input>:157: warning [p 1, 3.3i]: can't break line
touch -r Documentation/lei-forget-mail-sync.pod Documentation/lei-forget-mail-sync.txt+
mv Documentation/lei-forget-mail-sync.txt+ Documentation/lei-forget-mail-sync.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-forget-search.1 >Documentation/lei-forget-search.txt+
troff: <standard input>:162: warning [p 1, 4.0i]: can't break line
touch -r Documentation/lei-forget-search.pod Documentation/lei-forget-search.txt+
mv Documentation/lei-forget-search.txt+ Documentation/lei-forget-search.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-import.1 >Documentation/lei-import.txt+
troff: <standard input>:222: warning [p 2, 1.5i]: can't break line
touch -r Documentation/lei-import.pod Documentation/lei-import.txt+
mv Documentation/lei-import.txt+ Documentation/lei-import.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-index.1 >Documentation/lei-index.txt+
troff: <standard input>:188: warning [p 1, 7.3i]: can't break line
touch -r Documentation/lei-index.pod Documentation/lei-index.txt+
mv Documentation/lei-index.txt+ Documentation/lei-index.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-init.1 >Documentation/lei-init.txt+
troff: <standard input>:166: warning [p 1, 4.0i]: can't break line
touch -r Documentation/lei-init.pod Documentation/lei-init.txt+
mv Documentation/lei-init.txt+ Documentation/lei-init.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-inspect.1 >Documentation/lei-inspect.txt+
troff: <standard input>:178: warning [p 1, 5.8i]: can't break line
touch -r Documentation/lei-inspect.pod Documentation/lei-inspect.txt+
mv Documentation/lei-inspect.txt+ Documentation/lei-inspect.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-lcat.1 >Documentation/lei-lcat.txt+
troff: <standard input>:222: warning [p 1, 10.0i]: can't break line
touch -r Documentation/lei-lcat.pod Documentation/lei-lcat.txt+
mv Documentation/lei-lcat.txt+ Documentation/lei-lcat.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-ls-external.1 >Documentation/lei-ls-external.txt+
troff: <standard input>:177: warning [p 1, 5.3i]: can't break line
touch -r Documentation/lei-ls-external.pod Documentation/lei-ls-external.txt+
mv Documentation/lei-ls-external.txt+ Documentation/lei-ls-external.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-ls-label.1 >Documentation/lei-ls-label.txt+
troff: <standard input>:171: warning [p 1, 4.3i]: can't break line
touch -r Documentation/lei-ls-label.pod Documentation/lei-ls-label.txt+
mv Documentation/lei-ls-label.txt+ Documentation/lei-ls-label.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-ls-mail-source.1 >Documentation/lei-ls-mail-source.txt+
troff: <standard input>:178: warning [p 1, 5.8i]: can't break line
touch -r Documentation/lei-ls-mail-source.pod Documentation/lei-ls-mail-source.txt+
mv Documentation/lei-ls-mail-source.txt+ Documentation/lei-ls-mail-source.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-ls-mail-sync.1 >Documentation/lei-ls-mail-sync.txt+
troff: <standard input>:177: warning [p 1, 5.3i]: can't break line
touch -r Documentation/lei-ls-mail-sync.pod Documentation/lei-ls-mail-sync.txt+
mv Documentation/lei-ls-mail-sync.txt+ Documentation/lei-ls-mail-sync.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-ls-search.1 >Documentation/lei-ls-search.txt+
troff: <standard input>:185: warning [p 1, 6.5i]: can't break line
touch -r Documentation/lei-ls-search.pod Documentation/lei-ls-search.txt+
mv Documentation/lei-ls-search.txt+ Documentation/lei-ls-search.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-ls-watch.1 >Documentation/lei-ls-watch.txt+
troff: <standard input>:155: warning [p 1, 3.0i]: can't break line
touch -r Documentation/lei-ls-watch.pod Documentation/lei-ls-watch.txt+
mv Documentation/lei-ls-watch.txt+ Documentation/lei-ls-watch.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-mail-diff.1 >Documentation/lei-mail-diff.txt+
troff: <standard input>:157: warning [p 1, 3.3i]: can't break line
touch -r Documentation/lei-mail-diff.pod Documentation/lei-mail-diff.txt+
mv Documentation/lei-mail-diff.txt+ Documentation/lei-mail-diff.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-mail-formats.5 >Documentation/lei-mail-formats.txt+
touch -r Documentation/lei-mail-formats.pod Documentation/lei-mail-formats.txt+
mv Documentation/lei-mail-formats.txt+ Documentation/lei-mail-formats.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-mail-sync-overview.7 >Documentation/lei-mail-sync-overview.txt+
troff: <standard input>:180: warning [p 1, 6.8i]: can't break line
touch -r Documentation/lei-mail-sync-overview.pod Documentation/lei-mail-sync-overview.txt+
mv Documentation/lei-mail-sync-overview.txt+ Documentation/lei-mail-sync-overview.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-overview.7 >Documentation/lei-overview.txt+
troff: <standard input>:260: warning [p 2, 8.8i]: can't break line
touch -r Documentation/lei-overview.pod Documentation/lei-overview.txt+
mv Documentation/lei-overview.txt+ Documentation/lei-overview.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-p2q.1 >Documentation/lei-p2q.txt+
troff: <standard input>:219: warning [p 2, 1.5i]: can't break line
touch -r Documentation/lei-p2q.pod Documentation/lei-p2q.txt+
mv Documentation/lei-p2q.txt+ Documentation/lei-p2q.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-q.1 >Documentation/lei-q.txt+
troff: <standard input>:428: warning [p 4, 6.2i]: can't break line
touch -r Documentation/lei-q.pod Documentation/lei-q.txt+
mv Documentation/lei-q.txt+ Documentation/lei-q.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-rediff.1 >Documentation/lei-rediff.txt+
troff: <standard input>:242: warning [p 2, 4.0i]: can't break line
touch -r Documentation/lei-rediff.pod Documentation/lei-rediff.txt+
mv Documentation/lei-rediff.txt+ Documentation/lei-rediff.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-refresh-mail-sync.1 >Documentation/lei-refresh-mail-sync.txt+
troff: <standard input>:176: warning [p 1, 6.2i]: can't break line
touch -r Documentation/lei-refresh-mail-sync.pod Documentation/lei-refresh-mail-sync.txt+
mv Documentation/lei-refresh-mail-sync.txt+ Documentation/lei-refresh-mail-sync.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-rm-watch.1 >Documentation/lei-rm-watch.txt+
troff: <standard input>:155: warning [p 1, 3.0i]: can't break line
touch -r Documentation/lei-rm-watch.pod Documentation/lei-rm-watch.txt+
mv Documentation/lei-rm-watch.txt+ Documentation/lei-rm-watch.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-rm.1 >Documentation/lei-rm.txt+
troff: <standard input>:198: warning [p 1, 8.7i]: can't break line
touch -r Documentation/lei-rm.pod Documentation/lei-rm.txt+
mv Documentation/lei-rm.txt+ Documentation/lei-rm.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-security.7 >Documentation/lei-security.txt+
troff: <standard input>:269: warning [p 2, 10.2i]: can't break line
touch -r Documentation/lei-security.pod Documentation/lei-security.txt+
mv Documentation/lei-security.txt+ Documentation/lei-security.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-store-format.5 >Documentation/lei-store-format.txt+
touch -r Documentation/lei-store-format.pod Documentation/lei-store-format.txt+
mv Documentation/lei-store-format.txt+ Documentation/lei-store-format.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-tag.1 >Documentation/lei-tag.txt+
troff: <standard input>:203: warning [p 1, 9.7i]: can't break line
touch -r Documentation/lei-tag.pod Documentation/lei-tag.txt+
mv Documentation/lei-tag.txt+ Documentation/lei-tag.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei-up.1 >Documentation/lei-up.txt+
troff: <standard input>:210: warning [p 1, 10.7i]: can't break line
touch -r Documentation/lei-up.pod Documentation/lei-up.txt+
mv Documentation/lei-up.txt+ Documentation/lei-up.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./lei.1 >Documentation/lei.txt+
troff: <standard input>:255: warning [p 2, 8.3i]: can't break line
touch -r Documentation/lei.pod Documentation/lei.txt+
mv Documentation/lei.txt+ Documentation/lei.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-clone.1 >Documentation/public-inbox-clone.txt+
troff: <standard input>:215: warning [p 1, 10.8i]: can't break line
touch -r Documentation/public-inbox-clone.pod Documentation/public-inbox-clone.txt+
mv Documentation/public-inbox-clone.txt+ Documentation/public-inbox-clone.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-compact.1 >Documentation/public-inbox-compact.txt+
troff: <standard input>:197: warning [p 1, 8.8i]: can't break line
touch -r Documentation/public-inbox-compact.pod Documentation/public-inbox-compact.txt+
mv Documentation/public-inbox-compact.txt+ Documentation/public-inbox-compact.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-config.5 >Documentation/public-inbox-config.txt+
troff: <standard input>:546: warning [p 6, 10.0i]: can't break line
touch -r Documentation/public-inbox-config.pod Documentation/public-inbox-config.txt+
mv Documentation/public-inbox-config.txt+ Documentation/public-inbox-config.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-convert.1 >Documentation/public-inbox-convert.txt+
troff: <standard input>:220: warning [p 2, 0.2i]: can't break line
touch -r Documentation/public-inbox-convert.pod Documentation/public-inbox-convert.txt+
mv Documentation/public-inbox-convert.txt+ Documentation/public-inbox-convert.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-daemon.8 >Documentation/public-inbox-daemon.txt+
troff: <standard input>:300: warning [p 3, 1.0i]: can't break line
touch -r Documentation/public-inbox-daemon.pod Documentation/public-inbox-daemon.txt+
mv Documentation/public-inbox-daemon.txt+ Documentation/public-inbox-daemon.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-edit.1 >Documentation/public-inbox-edit.txt+
troff: <standard input>:228: warning [p 2, 2.8i]: can't break line
touch -r Documentation/public-inbox-edit.pod Documentation/public-inbox-edit.txt+
mv Documentation/public-inbox-edit.txt+ Documentation/public-inbox-edit.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-extindex-format.5 >Documentation/public-inbox-extindex-format.txt+
touch -r Documentation/public-inbox-extindex-format.pod Documentation/public-inbox-extindex-format.txt+
mv Documentation/public-inbox-extindex-format.txt+ Documentation/public-inbox-extindex-format.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-extindex.1 >Documentation/public-inbox-extindex.txt+
troff: <standard input>:240: warning [p 2, 4.5i]: can't break line
touch -r Documentation/public-inbox-extindex.pod Documentation/public-inbox-extindex.txt+
mv Documentation/public-inbox-extindex.txt+ Documentation/public-inbox-extindex.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-fetch.1 >Documentation/public-inbox-fetch.txt+
troff: <standard input>:236: warning [p 2, 2.0i]: can't break line
touch -r Documentation/public-inbox-fetch.pod Documentation/public-inbox-fetch.txt+
mv Documentation/public-inbox-fetch.txt+ Documentation/public-inbox-fetch.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-glossary.7 >Documentation/public-inbox-glossary.txt+
touch -r Documentation/public-inbox-glossary.pod Documentation/public-inbox-glossary.txt+
mv Documentation/public-inbox-glossary.txt+ Documentation/public-inbox-glossary.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-httpd.1 >Documentation/public-inbox-httpd.txt+
troff: <standard input>:166: warning [p 1, 4.2i]: can't break line
touch -r Documentation/public-inbox-httpd.pod Documentation/public-inbox-httpd.txt+
mv Documentation/public-inbox-httpd.txt+ Documentation/public-inbox-httpd.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-imapd.1 >Documentation/public-inbox-imapd.txt+
troff: <standard input>:208: warning [p 1, 10.8i]: can't break line
touch -r Documentation/public-inbox-imapd.pod Documentation/public-inbox-imapd.txt+
mv Documentation/public-inbox-imapd.txt+ Documentation/public-inbox-imapd.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-index.1 >Documentation/public-inbox-index.txt+
troff: <standard input>:433: warning [p 4, 10.7i]: can't break line
touch -r Documentation/public-inbox-index.pod Documentation/public-inbox-index.txt+
mv Documentation/public-inbox-index.txt+ Documentation/public-inbox-index.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-init.1 >Documentation/public-inbox-init.txt+
troff: <standard input>:286: warning [p 2, 10.7i]: can't break line
touch -r Documentation/public-inbox-init.pod Documentation/public-inbox-init.txt+
mv Documentation/public-inbox-init.txt+ Documentation/public-inbox-init.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-learn.1 >Documentation/public-inbox-learn.txt+
troff: <standard input>:206: warning [p 1, 10.5i]: can't break line
touch -r Documentation/public-inbox-learn.pod Documentation/public-inbox-learn.txt+
mv Documentation/public-inbox-learn.txt+ Documentation/public-inbox-learn.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-mda.1 >Documentation/public-inbox-mda.txt+
troff: <standard input>:204: warning [p 1, 10.2i]: can't break line
touch -r Documentation/public-inbox-mda.pod Documentation/public-inbox-mda.txt+
mv Documentation/public-inbox-mda.txt+ Documentation/public-inbox-mda.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-nntpd.1 >Documentation/public-inbox-nntpd.txt+
troff: <standard input>:211: warning [p 1, 10.7i]: can't break line
touch -r Documentation/public-inbox-nntpd.pod Documentation/public-inbox-nntpd.txt+
mv Documentation/public-inbox-nntpd.txt+ Documentation/public-inbox-nntpd.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-overview.7 >Documentation/public-inbox-overview.txt+
troff: <standard input>:252: warning [p 2, 6.5i]: can't break line
touch -r Documentation/public-inbox-overview.pod Documentation/public-inbox-overview.txt+
mv Documentation/public-inbox-overview.txt+ Documentation/public-inbox-overview.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-purge.1 >Documentation/public-inbox-purge.txt+
troff: <standard input>:200: warning [p 1, 9.7i]: can't break line
touch -r Documentation/public-inbox-purge.pod Documentation/public-inbox-purge.txt+
mv Documentation/public-inbox-purge.txt+ Documentation/public-inbox-purge.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-tuning.7 >Documentation/public-inbox-tuning.txt+
troff: <standard input>:295: warning [p 3, 3.8i]: can't break line
touch -r Documentation/public-inbox-tuning.pod Documentation/public-inbox-tuning.txt+
mv Documentation/public-inbox-tuning.txt+ Documentation/public-inbox-tuning.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-v1-format.5 >Documentation/public-inbox-v1-format.txt+
touch -r Documentation/public-inbox-v1-format.pod Documentation/public-inbox-v1-format.txt+
mv Documentation/public-inbox-v1-format.txt+ Documentation/public-inbox-v1-format.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-v2-format.5 >Documentation/public-inbox-v2-format.txt+
touch -r Documentation/public-inbox-v2-format.pod Documentation/public-inbox-v2-format.txt+
mv Documentation/public-inbox-v2-format.txt+ Documentation/public-inbox-v2-format.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-watch.1 >Documentation/public-inbox-watch.txt+
troff: <standard input>:320: warning [p 3, 6.2i]: can't break line
touch -r Documentation/public-inbox-watch.pod Documentation/public-inbox-watch.txt+
mv Documentation/public-inbox-watch.txt+ Documentation/public-inbox-watch.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox-xcpdb.1 >Documentation/public-inbox-xcpdb.txt+
troff: <standard input>:261: warning [p 2, 6.2i]: can't break line
touch -r Documentation/public-inbox-xcpdb.pod Documentation/public-inbox-xcpdb.txt+
mv Documentation/public-inbox-xcpdb.txt+ Documentation/public-inbox-xcpdb.txt
COLUMNS=80 MANWIDTH=80 TERM=dumb MANOPT='--nj --nh' man ./public-inbox.cgi.1 >Documentation/public-inbox.cgi.txt+
troff: <standard input>:160: warning [p 1, 3.8i]: can't break line
touch -r Documentation/public-inbox.cgi.pod Documentation/public-inbox.cgi.txt+
mv Documentation/public-inbox.cgi.txt+ Documentation/public-inbox.cgi.txt
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -w Documentation/standards.perl >Documentation/standards.txt+
touch -r Documentation/standards.perl Documentation/standards.txt+
mv Documentation/standards.txt+ Documentation/standards.txt
"/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -I lib -w Documentation/mknews.perl NEWS v1.7.0 v1.6.1 v1.6.0 v1.5.0 v1.4.0 v1.3.0 v1.2.0 v1.1.0-pre1 v1.0.0
running tests
server sha256$a93bdc2c300839c3d348c8f99aff472421883c49e249b44f6e43a30ed517c848
server2 sha256$76b1e06d72c3d83487b0d70a22dee3e09ce5546011231d87ac65ab7aace2126d
server-ecc sha256$0b12eefecb16e70ccb65385e2a17f2a30f51e2046712d9bbd174d9dbdb640ea0
client sha256$3b1f69dd8c8844b84f5bada908359859d88868bea35651bcfe6fc7d609e88eae
+ openssl x509 -in server-cert.pem -out server-cert.der -outform der
+ openssl rsa -in server-key.pem -out server-key.der -outform der
writing RSA key
+ openssl rsa -in server-key.pem -out server-key.enc -passout pass:bluebell
writing RSA key
+ openssl rsa -in client-key.pem -out client-key.enc -passout pass:opossum
writing RSA key
+ openssl pkcs12 -export -in server-cert.pem -inkey server-key.pem -out server.p12 -passout pass:
+ openssl pkcs12 -export -in server-cert.pem -inkey server-key.pem -out server_enc.p12 -passout pass:bluebell
check flags: SHELL=/nix/store/pbfraw351mksnkp2ni9c4rkc9cpp89iv-bash-5.1-p12/bin/bash VERBOSE=y test
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
VERSION=1.7.0 "/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" -w ./version-gen.perl
PERL_DL_NONLAZY=1 "/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/index-git-times.t t/time.t t/address.t t/emergency.t t/lei-import-imap.t t/shared_kv.t t/inbox_idle.t t/mbox_reader.t t/psgi_multipart_not.t t/nntp.t t/v1reindex.t t/kqnotify.t t/lei_dedupe.t t/mime.t t/psgi_search.t t/uri_nntps.t t/nulsubject.t t/altid.t t/filter_rubylang.t t/eml_content_disposition.t t/filter_subjecttag.t t/filter_mirror.t t/lei-tag.t t/dir_idle.t t/lei-externals.t t/thread-index-gap.t t/lei-import-maildir.t t/cmd_ipc.t t/indexlevels-mirror.t t/linkify.t t/imapd-tls.t t/nntpd.t t/lei-daemon.t t/lei-export-kw.t t/www_altid.t t/mbox_lock.t t/imap_searchqp.t t/replace.t t/imap_tracker.t t/httpd.t t/precheck.t t/edit.t t/lei-q-thread.t t/lei_saved_search.t t/purge.t t/solver_git.t t/psgi_attach.t t/lei_xsearch.t t/lei_overview.t t/watch_filter_rubylang.t t/lei-p2q.t t/altid_v2.t t/ipc.t t/v2mirror.t t/hval.t t/imap.t t/idx_stack.t t/reply.t t/search-thr-index.t t/psgi_v2.t t/psgi_scan_all.t t/reindex-time-range.t t/mdir_reader.t t/imapd.t t/ds-leak.t t/extindex-psgi.t t/lei-import-nntp.t t/lei-q-save.t t/lei-lcat.t t/nntpd-v2.t t/sigfd.t t/xcpdb-reshard.t t/git.t t/view.t t/indexlevels-mirror-v1.t t/plack.t t/lei-inspect.t t/filter_vger.t t/lei_external.t t/ds-kqxs.t t/nntpd-tls.t t/v2index-late-dupe.t t/init.t t/gcf2_client.t t/msg_iter.t t/inbox.t t/over.t t/v2dupindex.t t/psgi_text.t t/lei_mail_sync.t t/import.t t/lei-import.t t/lei-refresh-mail-sync.t t/msgtime.t t/lei-convert.t t/psgi_bad_mids.t t/net_reader-imap.t t/eml_content_type.t t/config_limiter.t t/nodatacow.t t/mid.t t/on_destroy.t t/admin.t t/lei-up.t t/lei-index.t t/cgi.t t/rename_noreplace.t t/lei_store.t t/lei-q-remote-import.t t/v2mda.t t/fake_inotify.t t/httpd-corner.t t/gcf2.t t/multi-mid.t t/extsearch.t t/content_hash.t t/www_static.t t/ds-poll.t t/httpd-https.t t/lei_lcat.t t/lei.t t/watch_maildir.t t/uri_imap.t t/epoll.t t/gzip_filter.t t/v2-add-remove-add.t t/thread-cycle.t t/v2reindex.t t/watch_imap.t t/lei-import-http.t t/v1-add-remove-add.t t/qspawn.t t/config.t t/lei-q-kw.t t/spamcheck_spamc.t t/httpd-unix.t t/miscsearch.t t/watch_multiple_headers.t t/psgi_mount.t t/mda_filter_rubylang.t t/msgmap.t t/feed.t t/watch_maildir_v2.t t/filter_base.t t/mda.t
t/address.t .................. ok    
t/admin.t .................... ok    
t/altid.t .................... ok   
t/altid_v2.t ................. ok   
t/cgi.t ...................... ok    
t/cmd_ipc.t .................. ok    
t/config.t ................... ok    
t/config_limiter.t ........... ok    
t/content_hash.t ............. ok    
t/dir_idle.t ................. ok    
t/ds-kqxs.t .................. skipped: DSKQXS is only for *BSD systems
t/ds-leak.t .................. ok   
t/ds-poll.t .................. ok    
t/edit.t ..................... ok    
t/emergency.t ................ ok    
t/eml_content_disposition.t .. ok    
t/eml_content_type.t ......... ok    
t/epoll.t .................... ok   
t/extindex-psgi.t ............ ok    
t/extsearch.t ................ ok     
t/fake_inotify.t ............. ok   
t/feed.t ..................... ok    
t/filter_base.t .............. ok   
t/filter_mirror.t ............ ok   
t/filter_rubylang.t .......... ok   
t/filter_subjecttag.t ........ ok   
t/filter_vger.t .............. ok   
t/gcf2.t ..................... 1/? fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
t/gcf2.t ..................... ok    
t/gcf2_client.t .............. ok    
t/git.t ...................... ok    
t/gzip_filter.t .............. ok   
t/httpd-corner.t ............. ok     
t/httpd-https.t .............. ok    
t/httpd-unix.t ............... ok    
t/httpd.t .................... ok    
t/hval.t ..................... ok    
t/idx_stack.t ................ ok    
t/imap.t ..................... ok    
t/imap_searchqp.t ............ ok    
t/imap_tracker.t ............. ok   
t/imapd-tls.t ................ ok    
t/imapd.t .................... 2/? # waiting for initial fetch...
# inbox unlocked on initial fetch, waiting for IDLE
t/imapd.t .................... 180/? # waiting for IMAP IDLE wakeup
# inbox unlocked on IDLE wakeup
# waiting for -watch reload + initial fetch
# waiting for PollInterval wakeup
# inbox unlocked (poll)
t/imapd.t .................... ok     
t/import.t ................... ok    
t/inbox.t .................... ok    
t/inbox_idle.t ............... ok    
t/index-git-times.t .......... ok    
t/indexlevels-mirror-v1.t .... ok     
t/indexlevels-mirror.t ....... ok     
t/init.t ..................... 65/? # err=no email in From:  or Sender: 
# no name in From:  or Sender: 
# err=no email in From:  or Sender: 
# no name in From:  or Sender: 
t/init.t ..................... ok    
t/ipc.t ...................... ok    
t/kqnotify.t ................. skipped: KQNotify is only for *BSD systems
t/lei-convert.t .............. 1/? 
#   Failed test 'got expected emails in Maildir'
#   at t/lei-convert.t line 63.
#          got: '0'
#     expected: '15'
# # converted 15 messages

#   Failed test 'Maildir output matches mboxrd'
#   at t/lei-convert.t line 72.
#     Structures begin differing at:
#          $got->[0] = Does not exist
#     $expected->[0] = PublicInbox::Eml=HASH(0x3384268)

#   Failed test 'mboxrd round-tripped through Maildir w/ flags'
#   at t/lei-convert.t line 79.
#     Structures begin differing at:
#          $got->[0] = PublicInbox::Eml=HASH(0x3505cd0)
#     $expected->[0] = Does not exist

#   Failed test '`seen' flag set in Maildir'
#   at t/lei-convert.t line 125.
#                   '/build/pi-lei-convert-5666-Cu05/lei-daemon/md2/tmp/7b1157a4,621d7780,1650,1'
#     doesn't match '(?^::2,S\z)'

#   Failed test '`seen' flag preserved'
#   at t/lei-convert.t line 127.
#                   ''
#     doesn't match '(?^ms:^Status: RO)'
# Looks like you failed 5 tests of 50.
t/lei-convert.t .............. Dubious, test returned 5 (wstat 1280, 0x500)
Failed 5/50 subtests 
t/lei-daemon.t ............... ok    
t/lei-export-kw.t ............ All 2 subtests passed 
t/lei-externals.t ............ ok     
t/lei-import-http.t .......... ok    
t/lei-import-imap.t .......... ok    
t/lei-import-maildir.t ....... ok    
t/lei-import-nntp.t .......... ok    
t/lei-import.t ............... ok    
t/lei-index.t ................ ok    
t/lei-inspect.t .............. ok   
t/lei-lcat.t ................. ok    
t/lei-p2q.t .................. ok    
t/lei-q-kw.t ................. 1/? Bailout called.  Further testing stopped:  # /build/pi-lei-q-kw-6884-0YKN/lei-daemon/.local/share/lei/store 1/1
FAILED--Further testing stopped: # /build/pi-lei-q-kw-6884-0YKN/lei-daemon/.local/share/lei/store 1/1
make: *** [Makefile:1207: test_dynamic] Error 255
```
