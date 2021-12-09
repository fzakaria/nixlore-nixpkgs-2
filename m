From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: some gtk3 programs crash when using file picker component when on plasma desktop
Date: Thu, 09 Dec 2021 08:59:57 +0000
Message-ID: <149812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149812
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using a GTK component to choose a file from the filesystem in audacity-gtk3, grsync and zim packages, they have a segmentation fault and stop. This only happen when using plasma desktop, it works fine in Gnome or Xfce desktop (I didn't try other environments).

I tried to use an open file GTK component from foliate, cozy, gimp, pidgin, filezilla, gedit, easytag, geany, gthumb, pcmanfm, claws-mail, deluge, transmission-gtk, remmina, osmo without a crash.

What I see in common for these three packages is they existed in gtk2 flavor before and maybe something in the code is wrong now with gtk3. It may be related to a theme issue, I had a similar issue with some file picker component on another OS which was related to GTK themes.

### Steps To Reproduce

Steps to reproduce the behavior:
For audacity-gtk3
- log in a plasma desktop
- run audacity-gtk3
- from menu file, click Open
- audacity crashes

This is also reproducible with zim:
- log in a plasma desktop
- open zim
- menu File > Import page
- zim crashes

with grsync:
- log in a plasma desktop
- open grsync
- click on "Open" for source or destination
- it crashes

### Expected behavior

it shouldn't crash

### Additional context

I used gdb to get some extra information for audacity
```
Thread 1 "audacity" received signal SIGTRAP, Trace/breakpoint trap.
0x00007ffff5e56a07 in g_log_structured_array () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libglib-2.0.so.0
(gdb) bt
#0  0x00007ffff5e56a07 in g_log_structured_array () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libglib-2.0.so.0
#1  0x00007ffff5e56e15 in g_log_default_handler () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libglib-2.0.so.0
#2  0x00007ffff5e5705e in g_logv () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libglib-2.0.so.0
#3  0x00007ffff5e5730f in g_log () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libglib-2.0.so.0
#4  0x00007ffff6083cfa in g_settings_set_property () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgio-2.0.so.0
#5  0x00007ffff5f4b9b6 in object_set_property () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#6  0x00007ffff5f4bd6c in g_object_new_internal () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#7  0x00007ffff5f4d688 in g_object_new_valist () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#8  0x00007ffff5f4dbb9 in g_object_new () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#9  0x00007ffff66f546c in _gtk_file_chooser_get_settings_for_widget () from /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/lib/libgtk-3.so.0
#10 0x00007ffff66f6460 in gtk_file_chooser_widget_get_default_size () from /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/lib/libgtk-3.so.0
#11 0x00007ffff66f09d6 in file_chooser_widget_default_size_changed () from /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/lib/libgtk-3.so.0
#12 0x00007ffff5f4664f in g_closure_invoke () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#13 0x00007ffff5f5837b in signal_emit_unlocked_R.isra.0 () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#14 0x00007ffff5f5ea5f in g_signal_emit_valist () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#15 0x00007ffff5f5f1df in g_signal_emit_by_name () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#16 0x00007ffff5f46879 in _g_closure_invoke_va () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#17 0x00007ffff5f5ed2b in g_signal_emit_valist () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#18 0x00007ffff5f5efbf in g_signal_emit () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#19 0x00007ffff5f46879 in _g_closure_invoke_va () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#20 0x00007ffff5f5ed2b in g_signal_emit_valist () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#21 0x00007ffff5f5efbf in g_signal_emit () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#22 0x00007ffff68167f5 in gtk_style_context_validate () from /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/lib/libgtk-3.so.0
#23 0x00007ffff66c6f89 in gtk_css_widget_node_validate () from /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/lib/libgtk-3.so.0
#24 0x00007ffff66aa44a in gtk_css_node_validate_internal.part () from /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/lib/libgtk-3.so.0
#25 0x00007ffff66aa47b in gtk_css_node_validate_internal.part () from /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/lib/libgtk-3.so.0
#26 0x00007ffff66aa47b in gtk_css_node_validate_internal.part () from /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/lib/libgtk-3.so.0
#27 0x00007ffff68d0e76 in gtk_window_show () from /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/lib/libgtk-3.so.0
--Type <RET> for more, q to quit, c to continue without paging--
#28 0x00007ffff5f4664f in g_closure_invoke () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#29 0x00007ffff5f58011 in signal_emit_unlocked_R.isra.0 () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#30 0x00007ffff5f5ea5f in g_signal_emit_valist () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#31 0x00007ffff5f5efbf in g_signal_emit () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#32 0x00007ffff68bd386 in gtk_widget_show () from /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/lib/libgtk-3.so.0
#33 0x00007ffff7819105 in wxWindow::Show(bool) () from /nix/store/mx61hhxa744gj6ha9dwp2grw9fjmf12s-wxwidgets-3.1.4/lib/libwx_gtk3u_core-3.1.so.3
#34 0x00007ffff780240c in wxTopLevelWindowGTK::Show(bool) () from /nix/store/mx61hhxa744gj6ha9dwp2grw9fjmf12s-wxwidgets-3.1.4/lib/libwx_gtk3u_core-3.1.so.3
#35 0x00007ffff785684c in wxDialog::Show(bool) () from /nix/store/mx61hhxa744gj6ha9dwp2grw9fjmf12s-wxwidgets-3.1.4/lib/libwx_gtk3u_core-3.1.so.3
#36 0x00007ffff7856abb in wxDialog::ShowModal() () from /nix/store/mx61hhxa744gj6ha9dwp2grw9fjmf12s-wxwidgets-3.1.4/lib/libwx_gtk3u_core-3.1.so.3
#37 0x0000000001009a37 in FileDialog::ShowModal() ()
#38 0x0000000000a1624b in ProjectFileManager::ShowOpenDialog(FileNames::Operation, FileNames::FileType const&) ()
#39 0x0000000000a2a5f5 in ProjectManager::OpenFiles(AudacityProject*) ()
#40 0x0000000000b3d7e4 in CommandManager::HandleCommandEntry(AudacityProject&, CommandListEntry const*, std::bitset<64ul>, bool, wxEvent const*) ()
#41 0x0000000000b43b38 in CommandManager::HandleMenuID(AudacityProject&, int, std::bitset<64ul>, bool) ()
#42 0x0000000000a3951c in ProjectWindow::OnMenu(wxCommandEvent&) ()
#43 0x00007ffff7ecd11e in wxEvtHandler::ProcessEventIfMatchesId(wxEventTableEntryBase const&, wxEvtHandler*, wxEvent&) () from /nix/store/mx61hhxa744gj6ha9dwp2grw9fjmf12s-wxwidgets-3.1.4/lib/libwx_baseu-3.1.so.3
#44 0x00007ffff7ecd293 in wxEventHashTable::HandleEvent(wxEvent&, wxEvtHandler*) () from /nix/store/mx61hhxa744gj6ha9dwp2grw9fjmf12s-wxwidgets-3.1.4/lib/libwx_baseu-3.1.so.3
#45 0x00007ffff7ecd949 in wxEvtHandler::TryHereOnly(wxEvent&) () from /nix/store/mx61hhxa744gj6ha9dwp2grw9fjmf12s-wxwidgets-3.1.4/lib/libwx_baseu-3.1.so.3
#46 0x00007ffff7ecd3a3 in wxEvtHandler::DoTryChain(wxEvent&) () from /nix/store/mx61hhxa744gj6ha9dwp2grw9fjmf12s-wxwidgets-3.1.4/lib/libwx_baseu-3.1.so.3
#47 0x00007ffff7ecdad1 in wxEvtHandler::ProcessEvent(wxEvent&) () from /nix/store/mx61hhxa744gj6ha9dwp2grw9fjmf12s-wxwidgets-3.1.4/lib/libwx_baseu-3.1.so.3
#48 0x00007ffff79de6ca in wxWindowBase::TryAfter(wxEvent&) () from /nix/store/mx61hhxa744gj6ha9dwp2grw9fjmf12s-wxwidgets-3.1.4/lib/libwx_gtk3u_core-3.1.so.3
#49 0x00007ffff7ecf4a7 in wxEvtHandler::SafelyProcessEvent(wxEvent&) () from /nix/store/mx61hhxa744gj6ha9dwp2grw9fjmf12s-wxwidgets-3.1.4/lib/libwx_baseu-3.1.so.3
#50 0x00007ffff798f390 in wxMenuBase::DoProcessEvent(wxMenuBase*, wxEvent&, wxWindow*) () from /nix/store/mx61hhxa744gj6ha9dwp2grw9fjmf12s-wxwidgets-3.1.4/lib/libwx_gtk3u_core-3.1.so.3
#51 0x00007ffff798f5f8 in wxMenuBase::SendEvent(int, int) () from /nix/store/mx61hhxa744gj6ha9dwp2grw9fjmf12s-wxwidgets-3.1.4/lib/libwx_gtk3u_core-3.1.so.3
#52 0x00007ffff786991f in menuitem_activate () from /nix/store/mx61hhxa744gj6ha9dwp2grw9fjmf12s-wxwidgets-3.1.4/lib/libwx_gtk3u_core-3.1.so.3
#53 0x00007ffff5f4664f in g_closure_invoke () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#54 0x00007ffff5f5837b in signal_emit_unlocked_R.isra.0 () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#55 0x00007ffff5f5ea5f in g_signal_emit_valist () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#56 0x00007ffff5f5efbf in g_signal_emit () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#57 0x00007ffff68b6964 in gtk_widget_activate () from /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/lib/libgtk-3.so.0
#58 0x00007ffff677bbf6 in gtk_menu_shell_activate_item () from /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/lib/libgtk-3.so.0
#59 0x00007ffff677bed3 in gtk_menu_shell_button_release () from /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/lib/libgtk-3.so.0
#60 0x00007ffff66099f4 in _gtk_marshal_BOOLEAN__BOXEDv () from /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/lib/libgtk-3.so.0
#61 0x00007ffff5f46879 in _g_closure_invoke_va () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#62 0x00007ffff5f5e184 in g_signal_emit_valist () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#63 0x00007ffff5f5efbf in g_signal_emit () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libgobject-2.0.so.0
#64 0x00007ffff68b3ba4 in gtk_widget_event_internal.part () from /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/lib/libgtk-3.so.0
#65 0x00007ffff67665e0 in propagate_event () from /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/lib/libgtk-3.so.0
#66 0x00007ffff67681e3 in gtk_main_do_event () from /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/lib/libgtk-3.so.0
#67 0x00007ffff64a2b15 in _gdk_event_emit () from /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/lib/libgdk-3.so.0
#68 0x00007ffff64f8b82 in gdk_event_source_dispatch () from /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/lib/libgdk-3.so.0
--Type <RET> for more, q to quit, c to continue without paging--
#69 0x00007ffff5e4faab in g_main_context_dispatch () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libglib-2.0.so.0
#70 0x00007ffff5e4fd58 in g_main_context_iterate.constprop () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libglib-2.0.so.0
#71 0x00007ffff5e5004b in g_main_loop_run () from /nix/store/mbgcj6maiy41m0hacf1pw5nw56m3wn3q-glib-2.70.1/lib/libglib-2.0.so.0
#72 0x00007ffff6767235 in gtk_main () from /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/lib/libgtk-3.so.0
#73 0x00007ffff77eb405 in wxGUIEventLoop::DoRun() () from /nix/store/mx61hhxa744gj6ha9dwp2grw9fjmf12s-wxwidgets-3.1.4/lib/libwx_gtk3u_core-3.1.so.3
#74 0x00007ffff7da519d in wxEventLoopBase::Run() () from /nix/store/mx61hhxa744gj6ha9dwp2grw9fjmf12s-wxwidgets-3.1.4/lib/libwx_baseu-3.1.so.3
#75 0x00007ffff7d711f5 in wxAppConsoleBase::MainLoop() () from /nix/store/mx61hhxa744gj6ha9dwp2grw9fjmf12s-wxwidgets-3.1.4/lib/libwx_baseu-3.1.so.3
#76 0x00007ffff7deb116 in wxEntry(int&, wchar_t**) () from /nix/store/mx61hhxa744gj6ha9dwp2grw9fjmf12s-wxwidgets-3.1.4/lib/libwx_baseu-3.1.so.3
#77 0x00000000007ec7a6 in main ()
```
### Notify maintainers

@lheckemann (audacity), @pSub (zim), @kuznero (grsync)

### Metadata

I'm using 21.11-small but problem also occurs on 21.11
```console
 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.334201.3b1e4c3cf2a"`
 - channels(solene): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/149812
