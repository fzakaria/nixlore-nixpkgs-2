From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.25.0 -> 0.25.1
Date: Sun, 29 May 2022 20:26:46 +0000
Message-ID: <175243.r988659957@nixpkgs.nixlore.dev>
In-Reply-To: <175243@nixpkgs.nixlore.dev>
References: <175243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175243#pullrequestreview-988659957
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also able to build this on `aarch64-darwin`, but an install test failed on `x86_64-linux`.

Logs...
```text
running install tests
test_os_window_size_calculation (kitty_tests.glfw.TestGLFW) ... ok
test_utf_8_strndup (kitty_tests.glfw.TestGLFW) ... ok
test_layout_operations (kitty_tests.layout.TestLayout) ... ok
test_overlay_layout_operations (kitty_tests.layout.TestLayout) ... ok
test_splits (kitty_tests.layout.TestLayout) ... ok
test_search_query_parser (kitty_tests.search_query_parser.TestSQP) ... ok
test_ip_hints (kitty_tests.hints.TestHints) ... ok
test_url_hints (kitty_tests.hints.TestHints) ... ok
test_word_trie (kitty_tests.unicode_input.TestUnicodeInput) ... ok
test_changed_center (kitty_tests.diff.TestDiff) ... ok
test_split_with_highlights (kitty_tests.diff.TestDiff) ... ok
test_backspace_wide_characters (kitty_tests.screen.TestScreen) ... ok
test_bottom_margin (kitty_tests.screen.TestScreen) ... ok
test_char_manipulation (kitty_tests.screen.TestScreen) ... ok
test_color_stack (kitty_tests.screen.TestScreen) ... ok
test_cursor_after_resize (kitty_tests.screen.TestScreen) ... ok
test_cursor_hidden (kitty_tests.screen.TestScreen) ... ok
test_cursor_movement (kitty_tests.screen.TestScreen) ... ok
test_detect_url (kitty_tests.screen.TestScreen) ... ok
test_dirty_lines (kitty_tests.screen.TestScreen) ... ok
test_draw_char (kitty_tests.screen.TestScreen) ... ok
test_draw_fast (kitty_tests.screen.TestScreen) ... ok
test_emoji_skin_tone_modifiers (kitty_tests.screen.TestScreen) ... ok
test_erase_in_screen (kitty_tests.screen.TestScreen) ... ok
test_hyperlinks (kitty_tests.screen.TestScreen) ... ok
test_key_encoding_flags_stack (kitty_tests.screen.TestScreen) ... ok
test_margins (kitty_tests.screen.TestScreen) ... ok
test_osc_52 (kitty_tests.screen.TestScreen) ... ok
test_pagerhist (kitty_tests.screen.TestScreen) ... ok
test_prompt_marking (kitty_tests.screen.TestScreen) ... ok
test_regional_indicators (kitty_tests.screen.TestScreen) ... ok
test_rep (kitty_tests.screen.TestScreen) ... ok
test_resize (kitty_tests.screen.TestScreen) ... ok
test_scrollback_fill_after_resize (kitty_tests.screen.TestScreen) ... ok
test_selection_as_text (kitty_tests.screen.TestScreen) ... ok
test_serialize (kitty_tests.screen.TestScreen) ... ok
test_sgr (kitty_tests.screen.TestScreen) ... ok
test_soft_hyphen (kitty_tests.screen.TestScreen) ... ok
test_tab_stops (kitty_tests.screen.TestScreen) ... ok
test_top_and_bottom_margin (kitty_tests.screen.TestScreen) ... ok
test_top_margin (kitty_tests.screen.TestScreen) ... ok
test_user_marking (kitty_tests.screen.TestScreen) ... ok
test_variation_selectors (kitty_tests.screen.TestScreen) ... ok
test_zwj (kitty_tests.screen.TestScreen) ... ok
test_all_kitten_names (kitty_tests.check_build.TestBuild) ... ok
test_ca_certificates (kitty_tests.check_build.TestBuild) ... skipped 'CA certificates are only tested on frozen builds'
test_exe (kitty_tests.check_build.TestBuild) ... ok
test_filesystem_locations (kitty_tests.check_build.TestBuild) ... ok
test_glfw_modules (kitty_tests.check_build.TestBuild) ... ok
test_loading_extensions (kitty_tests.check_build.TestBuild) ... ok
test_loading_shaders (kitty_tests.check_build.TestBuild) ... ok
test_pygments (kitty_tests.check_build.TestBuild) ... skipped 'Pygments is only tested on frozen builds'
test_ansi_repr (kitty_tests.datatypes.TestDataTypes) ... ok
test_color_profile (kitty_tests.datatypes.TestDataTypes) ... ok
test_historybuf (kitty_tests.datatypes.TestDataTypes) ... ok
test_line (kitty_tests.datatypes.TestDataTypes) ... ok
test_linebuf (kitty_tests.datatypes.TestDataTypes) ... ok
test_rewrap_narrower (kitty_tests.datatypes.TestDataTypes)
New buffer narrower ... ok
test_rewrap_simple (kitty_tests.datatypes.TestDataTypes)
Same width buffers ... ok
test_rewrap_wider (kitty_tests.datatypes.TestDataTypes)
New buffer wider ... ok
test_strip_csi (kitty_tests.datatypes.TestDataTypes) ... ok
test_to_color (kitty_tests.datatypes.TestDataTypes) ... ok
test_url_at (kitty_tests.datatypes.TestDataTypes) ... ok
test_utils (kitty_tests.datatypes.TestDataTypes) ... ok
test_conf_parsing (kitty_tests.options.TestConfParsing) ... ok
test_file_get (kitty_tests.file_transmission.TestFileTransmission) ... ok
test_file_put (kitty_tests.file_transmission.TestFileTransmission) ... ok
test_parse_ftc (kitty_tests.file_transmission.TestFileTransmission) ... ok
test_path_mapping_receive (kitty_tests.file_transmission.TestFileTransmission) ... ok
test_path_mapping_send (kitty_tests.file_transmission.TestFileTransmission) ... ok
test_rsync_roundtrip (kitty_tests.file_transmission.TestFileTransmission) ... ok
test_parsing_of_open_actions (kitty_tests.open_actions.TestOpenActions) ... [149 20:21:32.962874] Could not find shell to read environment
ok
test_num_users (kitty_tests.utmp.UTMPTest) ... ok
test_animation_frame_loading (kitty_tests.graphics.TestGraphics) ... ok
test_disk_cache (kitty_tests.graphics.TestGraphics) ... ok
test_gr_delete (kitty_tests.graphics.TestGraphics) ... ok
test_gr_operations_with_numbers (kitty_tests.graphics.TestGraphics) ... ok
test_gr_reset (kitty_tests.graphics.TestGraphics) ... ok
test_gr_scroll (kitty_tests.graphics.TestGraphics) ... ok
test_graphics_quota_enforcement (kitty_tests.graphics.TestGraphics) ... ok
test_image_put (kitty_tests.graphics.TestGraphics) ... ok
test_load_images (kitty_tests.graphics.TestGraphics) ... ok
test_load_png (kitty_tests.graphics.TestGraphics) ... ok
test_load_png_simple (kitty_tests.graphics.TestGraphics) ... ok
test_suppressing_gr_command_responses (kitty_tests.graphics.TestGraphics) ... ok
test_xor_data (kitty_tests.graphics.TestGraphics) ... ok
test_basic_pty_operations (kitty_tests.ssh.SSHKitten) ... ok
test_ssh_bootstrap_sh_cmd_limit (kitty_tests.ssh.SSHKitten) ... ok
test_ssh_bootstrap_with_different_launchers (kitty_tests.ssh.SSHKitten) ... ok
test_ssh_config_parsing (kitty_tests.ssh.SSHKitten) ... ok
test_ssh_connection_data (kitty_tests.ssh.SSHKitten) ... ok
test_ssh_copy (kitty_tests.ssh.SSHKitten) ... ok
test_ssh_env_vars (kitty_tests.ssh.SSHKitten) ... ok
test_ssh_leading_data (kitty_tests.ssh.SSHKitten) ... ok
test_ssh_login_shell_detection (kitty_tests.ssh.SSHKitten) ... ok
test_ssh_shell_integration (kitty_tests.ssh.SSHKitten) ... ok
test_line_edit (kitty_tests.tui.TestTUI) ... ok
test_multiprocessing_spawn (kitty_tests.tui.TestTUI) ... ok
test_mouse_selection (kitty_tests.mouse.TestMouse) ... ok
test_case_insensitive (kitty_tests.choose.TestMatcher) ... ok
test_delimiter (kitty_tests.choose.TestMatcher)
Test using a custom line delimiter ... ok
test_filtering (kitty_tests.choose.TestMatcher)
Non matching entries must be removed ... ok
test_marking (kitty_tests.choose.TestMatcher)
Marking of matched characters ... ok
test_positions (kitty_tests.choose.TestMatcher)
Output of positions ... ok
test_scoring (kitty_tests.choose.TestMatcher)
Scoring algorithm ... ok
test_threading (kitty_tests.choose.TestMatcher)
Test matching on a large data set with different number of threads ... ok
test_charsets (kitty_tests.parser.TestParser) ... ok
test_csi_code_rep (kitty_tests.parser.TestParser) ... ok
test_csi_codes (kitty_tests.parser.TestParser) ... ok
test_dcs_codes (kitty_tests.parser.TestParser) ... ok
test_deccara (kitty_tests.parser.TestParser) ... ok
test_desktop_notify (kitty_tests.parser.TestParser) ... ok
test_esc_codes (kitty_tests.parser.TestParser) ... ok
test_graphics_command (kitty_tests.parser.TestParser) ... ok
test_osc_codes (kitty_tests.parser.TestParser) ... ok
test_oth_codes (kitty_tests.parser.TestParser) ... ok
test_pending (kitty_tests.parser.TestParser) ... ok
test_sc81t (kitty_tests.parser.TestParser) ... ok
test_simple_parsing (kitty_tests.parser.TestParser) ... ok
test_box_drawing (kitty_tests.fonts.Rendering) ... [149 20:21:36.274432] Failed to find and load fontconfig
```
