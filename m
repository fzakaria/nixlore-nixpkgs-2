From: "Weathercold" <Weathercold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: Random crashes
Date: Wed, 26 Jul 2023 17:51:27 +0000
Message-ID: <237978.c1652254156@nixpkgs.nixlore.dev>
In-Reply-To: <237978@nixpkgs.nixlore.dev>
References: <237978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1652254156
X-GitHub-Login: Weathercold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running on Plasma Wayland with a scaling factor of 115%

Crash log
<pre>$ WAYLAND_DEBUG=1 code --verbose
Warning: 'ozone-platform-hint' is not in the list of known options, but still passed to Electron/Chromium.
Warning: 'enable-features' is not in the list of known options, but still passed to Electron/Chromium.
[ 847521.020]  -> wl_display@1.get_registry(new id wl_registry@2)
[ 847521.042]  -> wl_display@1.sync(new id wl_callback@3)
[ 847528.577] wl_display@1.delete_id(3)
[ 847528.601] wl_registry@2.global(1, "wl_compositor", 5)
[ 847528.611]  -> wl_registry@2.bind(1, "wl_compositor", 4, new id [unknown]@4)
[ 847528.624] wl_registry@2.global(3, "zwp_tablet_manager_v2", 1)
[ 847528.631] wl_registry@2.global(4, "zwp_keyboard_shortcuts_inhibit_manager_v1", 1)
[ 847528.637]  -> wl_registry@2.bind(4, "zwp_keyboard_shortcuts_inhibit_manager_v1", 1, new id [unknown]@5)
[ 847528.647] wl_registry@2.global(6, "xdg_wm_base", 4)
[ 847528.653]  -> wl_registry@2.bind(6, "xdg_wm_base", 4, new id [unknown]@6)
[ 847528.681] wl_registry@2.global(7, "zwlr_layer_shell_v1", 3)
[ 847528.690] wl_registry@2.global(8, "zxdg_decoration_manager_v1", 1)
[ 847528.696]  -> wl_registry@2.bind(8, "zxdg_decoration_manager_v1", 1, new id [unknown]@7)
[ 847528.705] wl_registry@2.global(9, "wp_viewporter", 1)
[ 847528.710]  -> wl_registry@2.bind(9, "wp_viewporter", 1, new id [unknown]@8)
[ 847528.718] wl_registry@2.global(10, "wp_fractional_scale_manager_v1", 1)
[ 847528.723] wl_registry@2.global(11, "wl_shm", 1)
[ 847528.729]  -> wl_registry@2.bind(11, "wl_shm", 1, new id [unknown]@9)
[ 847528.738] wl_registry@2.global(12, "wl_seat", 8)
[36146:0727/013001.051950:WARNING:wayland_object.cc(144)] Binding to wl_seat version 5 but version 8 is available.
[ 847528.795]  -> wl_registry@2.bind(12, "wl_seat", 5, new id [unknown]@10)
[ 847528.804] wl_registry@2.global(13, "zwp_pointer_gestures_v1", 3)
[36146:0727/013001.052011:WARNING:wayland_object.cc(144)] Binding to zwp_pointer_gestures_v1 version 1 but version 3 is available.
[ 847528.820]  -> wl_registry@2.bind(13, "zwp_pointer_gestures_v1", 1, new id [unknown]@11)
[ 847528.828] wl_registry@2.global(14, "zwp_pointer_constraints_v1", 1)
[ 847528.834]  -> wl_registry@2.bind(14, "zwp_pointer_constraints_v1", 1, new id [unknown]@12)
[ 847528.841] wl_registry@2.global(15, "zwp_relative_pointer_manager_v1", 1)
[ 847528.847]  -> wl_registry@2.bind(15, "zwp_relative_pointer_manager_v1", 1, new id [unknown]@13)
[ 847528.855] wl_registry@2.global(16, "wl_data_device_manager", 3)
[ 847528.887]  -> wl_registry@2.bind(16, "wl_data_device_manager", 3, new id [unknown]@14)
[ 847528.894]  -> wl_data_device_manager@14.get_data_device(new id wl_data_device@15, wl_seat@10)
[ 847528.905] wl_registry@2.global(17, "zwlr_data_control_manager_v1", 2)
[ 847528.914] wl_registry@2.global(18, "zwp_primary_selection_device_manager_v1", 1)
[ 847528.920]  -> wl_registry@2.bind(18, "zwp_primary_selection_device_manager_v1", 1, new id [unknown]@16)
[ 847528.930] wl_registry@2.global(19, "org_kde_kwin_idle", 1)
[ 847528.936]  -> wl_registry@2.bind(19, "org_kde_kwin_idle", 1, new id [unknown]@17)
[ 847528.947] wl_registry@2.global(20, "zwp_idle_inhibit_manager_v1", 1)
[ 847528.952]  -> wl_registry@2.bind(20, "zwp_idle_inhibit_manager_v1", 1, new id [unknown]@18)
[ 847528.960] wl_registry@2.global(21, "ext_idle_notifier_v1", 1)
[ 847528.966] wl_registry@2.global(22, "org_kde_plasma_shell", 8)
[ 847528.972] wl_registry@2.global(23, "org_kde_kwin_appmenu_manager", 1)
[ 847528.977] wl_registry@2.global(24, "org_kde_kwin_server_decoration_palette_manager", 1)
[ 847528.983] wl_registry@2.global(26, "org_kde_plasma_virtual_desktop_management", 2)
[ 847528.989] wl_registry@2.global(28, "org_kde_kwin_shadow_manager", 2)
[ 847528.995] wl_registry@2.global(29, "org_kde_kwin_dpms_manager", 1)
[ 847529.001] wl_registry@2.global(30, "org_kde_kwin_server_decoration_manager", 1)
[ 847529.006] wl_registry@2.global(31, "kde_output_management_v2", 3)
[ 847529.013] wl_registry@2.global(32, "zxdg_output_manager_v1", 3)
[ 847529.019]  -> wl_registry@2.bind(32, "zxdg_output_manager_v1", 3, new id [unknown]@19)
[ 847529.027] wl_registry@2.global(33, "wl_subcompositor", 1)
[ 847529.033]  -> wl_registry@2.bind(33, "wl_subcompositor", 1, new id [unknown]@20)
[ 847529.040] wl_registry@2.global(34, "zxdg_exporter_v2", 1)
[ 847529.046]  -> wl_registry@2.bind(34, "zxdg_exporter_v2", 1, new id [unknown]@21)
[ 847529.053] wl_registry@2.global(35, "zxdg_importer_v2", 1)
[ 847529.059] wl_registry@2.global(38, "xdg_activation_v1", 1)
[ 847529.064]  -> wl_registry@2.bind(38, "xdg_activation_v1", 1, new id [unknown]@22)
[ 847529.072] wl_registry@2.global(40, "wp_content_type_manager_v1", 1)
[ 847529.078]  -> wl_registry@2.bind(40, "wp_content_type_manager_v1", 1, new id [unknown]@23)
[ 847529.087] wl_registry@2.global(41, "wp_tearing_control_manager_v1", 1)
[ 847529.093] wl_registry@2.global(43, "wl_drm", 2)
[ 847529.098]  -> wl_registry@2.bind(43, "wl_drm", 2, new id [unknown]@24)
[ 847529.107]  -> wl_display@1.sync(new id wl_callback@25)
[ 847529.112] wl_registry@2.global(44, "zwp_linux_dmabuf_v1", 4)
[36146:0727/013001.052318:WARNING:wayland_object.cc(144)] Binding to zwp_linux_dmabuf_v1 version 3 but version 4 is available.
[ 847529.129]  -> wl_registry@2.bind(44, "zwp_linux_dmabuf_v1", 3, new id [unknown]@26)
[ 847529.134]  -> wl_display@1.sync(new id wl_callback@27)
[ 847529.142] wl_registry@2.global(46, "kde_output_device_v2", 2)
[ 847529.149] wl_registry@2.global(47, "wl_output", 4)
[ 847529.155]  -> wl_registry@2.bind(47, "wl_output", 4, new id [unknown]@28)
[ 847529.163]  -> zxdg_output_manager_v1@19.get_xdg_output(new id zxdg_output_v1@29, wl_output@28)
[ 847529.171] wl_registry@2.global(48, "wp_drm_lease_device_v1", 1)
[ 847529.177] wl_registry@2.global(49, "kde_output_order_v1", 1)
[ 847529.182] wl_registry@2.global(50, "zwp_text_input_manager_v1", 1)
[ 847529.187]  -> wl_registry@2.bind(50, "zwp_text_input_manager_v1", 1, new id [unknown]@30)
[ 847529.194] wl_registry@2.global(51, "zwp_text_input_manager_v2", 1)
[ 847529.200] wl_registry@2.global(52, "zwp_text_input_manager_v3", 1)
[ 847529.206] wl_registry@2.global(54, "org_kde_kwin_contrast_manager", 2)
[ 847529.211] wl_registry@2.global(55, "org_kde_kwin_blur_manager", 1)
[ 847529.216] wl_registry@2.global(56, "org_kde_kwin_slide_manager", 1)
[ 847529.222] wl_callback@3.done(787)
[ 847529.320] wl_display@1.delete_id(25)
[ 847529.327] wl_display@1.delete_id(27)
[ 847529.332] wl_seat@10.capabilities(7)
[ 847529.338]  -> wl_seat@10.get_keyboard(new id wl_keyboard@3)
[ 847529.349]  -> wl_seat@10.get_pointer(new id wl_pointer@31)
[ 847529.354]  -> wl_seat@10.get_touch(new id wl_touch@32)
[ 847529.360]  -> wl_compositor@4.create_surface(new id wl_surface@33)
[ 847529.369]  -> zwp_pointer_gestures_v1@11.get_pinch_gesture(new id zwp_pointer_gesture_pinch_v1@34, wl_pointer@31)
[ 847529.379] wl_seat@10.name("")
[ 847529.385] wl_drm@24.device("/dev/dri/renderD128")
[ 847529.567] wl_drm@24.format(808669761)
[ 847529.576] wl_drm@24.format(808669784)
[ 847529.579] wl_drm@24.format(808665665)
[ 847529.582] wl_drm@24.format(808665688)
[ 847529.585] wl_drm@24.format(875713089)
[ 847529.588] wl_drm@24.format(875713112)
[ 847529.594] wl_drm@24.format(909199186)
[ 847529.597] wl_drm@24.format(961959257)
[ 847529.600] wl_drm@24.format(825316697)
[ 847529.603] wl_drm@24.format(842093913)
[ 847529.605] wl_drm@24.format(909202777)
[ 847529.608] wl_drm@24.format(875713881)
[ 847529.611] wl_drm@24.format(842094158)
[ 847529.613] wl_drm@24.format(909203022)
[ 847529.616] wl_drm@24.format(1448695129)
[ 847529.619] wl_drm@24.capabilities(1)
[ 847529.621] wl_callback@25.done(787)
[ 847529.624] zwp_linux_dmabuf_v1@26.modifier(808665688, 33554436, 1079097857)
[ 847529.628] zwp_linux_dmabuf_v1@26.modifier(808665688, 33554436, 1079097601)
[ 847529.631] zwp_linux_dmabuf_v1@26.modifier(808665688, 33554436, 1079081217)
[ 847529.634] zwp_linux_dmabuf_v1@26.modifier(808665688, 33554432, 4200961)
[ 847529.637] zwp_linux_dmabuf_v1@26.modifier(808665688, 33554432, 4200705)
[ 847529.641] zwp_linux_dmabuf_v1@26.modifier(808665688, 33554432, 2561)
[ 847529.644] zwp_linux_dmabuf_v1@26.modifier(808665688, 33554432, 2305)
[ 847529.647] zwp_linux_dmabuf_v1@26.modifier(808665688, 0, 0)
[ 847529.651] zwp_linux_dmabuf_v1@26.modifier(875713112, 33554436, 1079097857)
[ 847529.654] zwp_linux_dmabuf_v1@26.modifier(875713112, 33554436, 1079097601)
[ 847529.656] zwp_linux_dmabuf_v1@26.modifier(875713112, 33554436, 1079081217)
[ 847529.659] zwp_linux_dmabuf_v1@26.modifier(875713112, 33554432, 4200961)
[ 847529.662] zwp_linux_dmabuf_v1@26.modifier(875713112, 33554432, 4200705)
[ 847529.665] zwp_linux_dmabuf_v1@26.modifier(875713112, 33554432, 2561)
[ 847529.669] zwp_linux_dmabuf_v1@26.modifier(875713112, 33554432, 2305)
[ 847529.672] zwp_linux_dmabuf_v1@26.modifier(875713112, 0, 0)
[ 847529.674] zwp_linux_dmabuf_v1@26.modifier(808669761, 33554436, 1079097857)
[ 847529.679] zwp_linux_dmabuf_v1@26.modifier(808669761, 33554436, 1079097601)
[ 847529.682] zwp_linux_dmabuf_v1@26.modifier(808669761, 33554436, 1079081217)
[ 847529.685] zwp_linux_dmabuf_v1@26.modifier(808669761, 33554432, 4200961)
[ 847529.688] zwp_linux_dmabuf_v1@26.modifier(808669761, 33554432, 4200705)
[ 847529.690] zwp_linux_dmabuf_v1@26.modifier(808669761, 33554432, 2561)
[ 847529.694] zwp_linux_dmabuf_v1@26.modifier(808669761, 33554432, 2305)
[ 847529.697] zwp_linux_dmabuf_v1@26.modifier(808669761, 0, 0)
[ 847529.699] zwp_linux_dmabuf_v1@26.modifier(538982482, 33554436, 1079097857)
[ 847529.701] zwp_linux_dmabuf_v1@26.modifier(538982482, 33554436, 1079097601)
[ 847529.704] zwp_linux_dmabuf_v1@26.modifier(538982482, 33554432, 4200961)
[ 847529.706] zwp_linux_dmabuf_v1@26.modifier(538982482, 33554432, 4200705)
[ 847529.710] zwp_linux_dmabuf_v1@26.modifier(538982482, 33554432, 2561)
[ 847529.713] zwp_linux_dmabuf_v1@26.modifier(538982482, 33554432, 2305)
[ 847529.716] zwp_linux_dmabuf_v1@26.modifier(538982482, 0, 0)
[ 847529.719] zwp_linux_dmabuf_v1@26.modifier(540422482, 33554436, 1079097857)
[ 847529.722] zwp_linux_dmabuf_v1@26.modifier(540422482, 33554436, 1079097601)
[ 847529.725] zwp_linux_dmabuf_v1@26.modifier(540422482, 33554432, 4200961)
[ 847529.728] zwp_linux_dmabuf_v1@26.modifier(540422482, 33554432, 4200705)
[ 847529.732] zwp_linux_dmabuf_v1@26.modifier(540422482, 33554432, 2561)
[ 847529.735] zwp_linux_dmabuf_v1@26.modifier(540422482, 33554432, 2305)
[ 847529.739] zwp_linux_dmabuf_v1@26.modifier(540422482, 0, 0)
[ 847529.742] zwp_linux_dmabuf_v1@26.modifier(909199186, 33554436, 1079097857)
[ 847529.745] zwp_linux_dmabuf_v1@26.modifier(909199186, 33554436, 1079097601)
[ 847529.748] zwp_linux_dmabuf_v1@26.modifier(909199186, 33554432, 4200961)
[ 847529.751] zwp_linux_dmabuf_v1@26.modifier(909199186, 33554432, 4200705)
[ 847529.754] zwp_linux_dmabuf_v1@26.modifier(909199186, 33554432, 2561)
[ 847529.757] zwp_linux_dmabuf_v1@26.modifier(909199186, 33554432, 2305)
[ 847529.760] zwp_linux_dmabuf_v1@26.modifier(909199186, 0, 0)
[ 847529.763] zwp_linux_dmabuf_v1@26.modifier(808665665, 33554436, 1079097857)
[ 847529.766] zwp_linux_dmabuf_v1@26.modifier(808665665, 33554436, 1079097601)
[ 847529.769] zwp_linux_dmabuf_v1@26.modifier(808665665, 33554436, 1079081217)
[ 847529.773] zwp_linux_dmabuf_v1@26.modifier(808665665, 33554432, 4200961)
[ 847529.775] zwp_linux_dmabuf_v1@26.modifier(808665665, 33554432, 4200705)
[ 847529.778] zwp_linux_dmabuf_v1@26.modifier(808665665, 33554432, 2561)
[ 847529.781] zwp_linux_dmabuf_v1@26.modifier(808665665, 33554432, 2305)
[ 847529.784] zwp_linux_dmabuf_v1@26.modifier(808665665, 0, 0)
[ 847529.786] zwp_linux_dmabuf_v1@26.modifier(875709016, 33554436, 1079097857)
[ 847529.789] zwp_linux_dmabuf_v1@26.modifier(875709016, 33554436, 1079097601)
[ 847529.792] zwp_linux_dmabuf_v1@26.modifier(875709016, 33554436, 1079081217)
[ 847529.796] zwp_linux_dmabuf_v1@26.modifier(875709016, 33554432, 4200961)
[ 847529.798] zwp_linux_dmabuf_v1@26.modifier(875709016, 33554432, 4200705)
[ 847529.801] zwp_linux_dmabuf_v1@26.modifier(875709016, 33554432, 2561)
[ 847529.805] zwp_linux_dmabuf_v1@26.modifier(875709016, 33554432, 2305)
[ 847529.807] zwp_linux_dmabuf_v1@26.modifier(875709016, 0, 0)
[ 847529.810] zwp_linux_dmabuf_v1@26.modifier(875713089, 33554436, 1079097857)
[ 847529.813] zwp_linux_dmabuf_v1@26.modifier(875713089, 33554436, 1079097601)
[ 847529.816] zwp_linux_dmabuf_v1@26.modifier(875713089, 33554436, 1079081217)
[ 847529.820] zwp_linux_dmabuf_v1@26.modifier(875713089, 33554432, 4200961)
[ 847529.823] zwp_linux_dmabuf_v1@26.modifier(875713089, 33554432, 4200705)
[ 847529.827] zwp_linux_dmabuf_v1@26.modifier(875713089, 33554432, 2561)
[ 847529.830] zwp_linux_dmabuf_v1@26.modifier(875713089, 33554432, 2305)
[ 847529.833] zwp_linux_dmabuf_v1@26.modifier(875713089, 0, 0)
[ 847529.836] zwp_linux_dmabuf_v1@26.modifier(943215175, 33554436, 1079097857)
[ 847529.839] zwp_linux_dmabuf_v1@26.modifier(943215175, 33554436, 1079097601)
[ 847529.842] zwp_linux_dmabuf_v1@26.modifier(943215175, 33554432, 4200961)
[ 847529.845] zwp_linux_dmabuf_v1@26.modifier(943215175, 33554432, 4200705)
[ 847529.848] zwp_linux_dmabuf_v1@26.modifier(943215175, 33554432, 2561)
[ 847529.851] zwp_linux_dmabuf_v1@26.modifier(943215175, 33554432, 2305)
[ 847529.854] zwp_linux_dmabuf_v1@26.modifier(943215175, 0, 0)
[ 847529.857] zwp_linux_dmabuf_v1@26.modifier(842224199, 33554436, 1079097857)
[ 847529.860] zwp_linux_dmabuf_v1@26.modifier(842224199, 33554436, 1079097601)
[ 847529.863] zwp_linux_dmabuf_v1@26.modifier(842224199, 33554436, 1079081217)
[ 847529.865] zwp_linux_dmabuf_v1@26.modifier(842224199, 33554432, 4200961)
[ 847529.867] zwp_linux_dmabuf_v1@26.modifier(842224199, 33554432, 4200705)
[ 847529.869] zwp_linux_dmabuf_v1@26.modifier(842224199, 33554432, 2561)
[ 847529.873] zwp_linux_dmabuf_v1@26.modifier(842224199, 33554432, 2305)
[ 847529.875] zwp_linux_dmabuf_v1@26.modifier(842224199, 0, 0)
[ 847529.878] zwp_linux_dmabuf_v1@26.modifier(1211384408, 33554436, 1079097857)
[ 847529.882] zwp_linux_dmabuf_v1@26.modifier(1211384408, 33554436, 1079097601)
[ 847529.884] zwp_linux_dmabuf_v1@26.modifier(1211384408, 33554432, 4200961)
[ 847529.886] zwp_linux_dmabuf_v1@26.modifier(1211384408, 33554432, 4200705)
[ 847529.889] zwp_linux_dmabuf_v1@26.modifier(1211384408, 33554432, 2561)
[ 847529.893] zwp_linux_dmabuf_v1@26.modifier(1211384408, 33554432, 2305)
[ 847529.895] zwp_linux_dmabuf_v1@26.modifier(1211384408, 0, 0)
[ 847529.898] zwp_linux_dmabuf_v1@26.modifier(942948952, 33554436, 1079097857)
[ 847529.901] zwp_linux_dmabuf_v1@26.modifier(942948952, 33554436, 1079097601)
[ 847529.904] zwp_linux_dmabuf_v1@26.modifier(942948952, 33554432, 4200961)
[ 847529.906] zwp_linux_dmabuf_v1@26.modifier(942948952, 33554432, 4200705)
[ 847529.909] zwp_linux_dmabuf_v1@26.modifier(942948952, 33554432, 2561)
[ 847529.912] zwp_linux_dmabuf_v1@26.modifier(942948952, 33554432, 2305)
[ 847529.915] zwp_linux_dmabuf_v1@26.modifier(942948952, 0, 0)
[ 847529.919] zwp_linux_dmabuf_v1@26.modifier(875708993, 33554436, 1079097857)
[ 847529.925] zwp_linux_dmabuf_v1@26.modifier(875708993, 33554436, 1079097601)
[ 847529.927] zwp_linux_dmabuf_v1@26.modifier(875708993, 33554436, 1079081217)
[ 847529.930] zwp_linux_dmabuf_v1@26.modifier(875708993, 33554432, 4200961)
[ 847529.933] zwp_linux_dmabuf_v1@26.modifier(875708993, 33554432, 4200705)
[ 847529.936] zwp_linux_dmabuf_v1@26.modifier(875708993, 33554432, 2561)
[ 847529.939] zwp_linux_dmabuf_v1@26.modifier(875708993, 33554432, 2305)
[ 847529.942] zwp_linux_dmabuf_v1@26.modifier(875708993, 0, 0)
[ 847529.945] zwp_linux_dmabuf_v1@26.modifier(808669784, 33554436, 1079097857)
[ 847529.947] zwp_linux_dmabuf_v1@26.modifier(808669784, 33554436, 1079097601)
[ 847529.950] zwp_linux_dmabuf_v1@26.modifier(808669784, 33554436, 1079081217)
[ 847529.954] zwp_linux_dmabuf_v1@26.modifier(808669784, 33554432, 4200961)
[ 847529.957] zwp_linux_dmabuf_v1@26.modifier(808669784, 33554432, 4200705)
[ 847529.958] zwp_linux_dmabuf_v1@26.modifier(808669784, 33554432, 2561)
[ 847529.961] zwp_linux_dmabuf_v1@26.modifier(808669784, 33554432, 2305)
[ 847529.964] zwp_linux_dmabuf_v1@26.modifier(808669784, 0, 0)
[ 847529.966] zwp_linux_dmabuf_v1@26.modifier(892424769, 33554436, 1079097857)
[ 847529.970] zwp_linux_dmabuf_v1@26.modifier(892424769, 33554436, 1079097601)
[ 847529.973] zwp_linux_dmabuf_v1@26.modifier(892424769, 33554432, 4200961)
[ 847529.975] zwp_linux_dmabuf_v1@26.modifier(892424769, 33554432, 4200705)
[ 847529.978] zwp_linux_dmabuf_v1@26.modifier(892424769, 33554432, 2561)
[ 847529.981] zwp_linux_dmabuf_v1@26.modifier(892424769, 33554432, 2305)
[ 847529.984] zwp_linux_dmabuf_v1@26.modifier(892424769, 0, 0)
[ 847529.988] zwp_linux_dmabuf_v1@26.modifier(1211384385, 33554436, 1079097857)
[ 847529.989] zwp_linux_dmabuf_v1@26.modifier(1211384385, 33554436, 1079097601)
[ 847529.993] zwp_linux_dmabuf_v1@26.modifier(1211384385, 33554432, 4200961)
[ 847529.996] zwp_linux_dmabuf_v1@26.modifier(1211384385, 33554432, 4200705)
[ 847529.998] zwp_linux_dmabuf_v1@26.modifier(1211384385, 33554432, 2561)
[ 847530.000] zwp_linux_dmabuf_v1@26.modifier(1211384385, 33554432, 2305)
[ 847530.004] zwp_linux_dmabuf_v1@26.modifier(1211384385, 0, 0)
[ 847530.007] zwp_linux_dmabuf_v1@26.modifier(942948929, 33554436, 1079097857)
[ 847530.010] zwp_linux_dmabuf_v1@26.modifier(942948929, 33554436, 1079097601)
[ 847530.014] zwp_linux_dmabuf_v1@26.modifier(942948929, 33554432, 4200961)
[ 847530.018] zwp_linux_dmabuf_v1@26.modifier(942948929, 33554432, 4200705)
[ 847530.021] zwp_linux_dmabuf_v1@26.modifier(942948929, 33554432, 2561)
[ 847530.025] zwp_linux_dmabuf_v1@26.modifier(942948929, 33554432, 2305)
[ 847530.028] zwp_linux_dmabuf_v1@26.modifier(942948929, 0, 0)
[ 847530.031] wl_callback@27.done(787)
[ 847530.035] wl_output@28.name("eDP-1")
[ 847530.038] wl_output@28.description("189YJ140HCA eDP-1-unknown")
[ 847530.041] wl_output@28.mode(1, 1920, 1080, 60008)
[ 847530.045] wl_output@28.scale(2)
[ 847530.048] wl_output@28.geometry(0, 0, 310, 170, 0, "189YJ140HCA", "eDP-1-unknown", 0)
[ 847530.052] wl_output@28.done()
[ 847530.055] zxdg_output_v1@29.logical_position(0, 0)
[ 847530.058] zxdg_output_v1@29.logical_size(1670, 939)
[ 847530.062] zxdg_output_v1@29.name("eDP-1")
[ 847530.065] zxdg_output_v1@29.description("189YJ140HCA eDP-1-unknown")
[ 847530.067] wl_output@28.done()
[ 847533.511]  -> wl_display@1.get_registry(new id wl_registry@2)
[ 847533.527]  -> wl_display@1.sync(new id wl_callback@3)
[ 847535.090] wl_display@1.delete_id(3)
[ 847535.103] wl_registry@2.global(1, "wl_compositor", 5)
[ 847535.108]  -> wl_registry@2.bind(1, "wl_compositor", 3, new id [unknown]@4)
[ 847535.114] wl_registry@2.global(3, "zwp_tablet_manager_v2", 1)
[ 847535.117]  -> wl_registry@2.bind(3, "zwp_tablet_manager_v2", 1, new id [unknown]@5)
[ 847535.121] wl_registry@2.global(4, "zwp_keyboard_shortcuts_inhibit_manager_v1", 1)
[ 847535.124]  -> wl_registry@2.bind(4, "zwp_keyboard_shortcuts_inhibit_manager_v1", 1, new id [unknown]@6)
[ 847535.129] wl_registry@2.global(6, "xdg_wm_base", 4)
[ 847535.132] wl_registry@2.global(7, "zwlr_layer_shell_v1", 3)
[ 847535.135] wl_registry@2.global(8, "zxdg_decoration_manager_v1", 1)
[ 847535.138] wl_registry@2.global(9, "wp_viewporter", 1)
[ 847535.141] wl_registry@2.global(10, "wp_fractional_scale_manager_v1", 1)
[ 847535.146] wl_registry@2.global(11, "wl_shm", 1)
[ 847535.148]  -> wl_registry@2.bind(11, "wl_shm", 1, new id [unknown]@7)
[ 847535.152] wl_registry@2.global(12, "wl_seat", 8)
[ 847535.155] wl_registry@2.global(13, "zwp_pointer_gestures_v1", 3)
[ 847535.158]  -> wl_registry@2.bind(13, "zwp_pointer_gestures_v1", 1, new id [unknown]@8)
[ 847535.162] wl_registry@2.global(14, "zwp_pointer_constraints_v1", 1)
[ 847535.164] wl_registry@2.global(15, "zwp_relative_pointer_manager_v1", 1)
[ 847535.168] wl_registry@2.global(16, "wl_data_device_manager", 3)
[ 847535.171]  -> wl_registry@2.bind(16, "wl_data_device_manager", 3, new id [unknown]@9)
[ 847535.174] wl_registry@2.global(17, "zwlr_data_control_manager_v1", 2)
[ 847535.188] wl_registry@2.global(18, "zwp_primary_selection_device_manager_v1", 1)
[ 847535.191]  -> wl_registry@2.bind(18, "zwp_primary_selection_device_manager_v1", 1, new id [unknown]@10)
[ 847535.194] wl_registry@2.global(19, "org_kde_kwin_idle", 1)
[ 847535.198] wl_registry@2.global(20, "zwp_idle_inhibit_manager_v1", 1)
[ 847535.202] wl_registry@2.global(21, "ext_idle_notifier_v1", 1)
[ 847535.205] wl_registry@2.global(22, "org_kde_plasma_shell", 8)
[ 847535.207] wl_registry@2.global(23, "org_kde_kwin_appmenu_manager", 1)
[ 847535.209] wl_registry@2.global(24, "org_kde_kwin_server_decoration_palette_manager", 1)
[ 847535.212] wl_registry@2.global(26, "org_kde_plasma_virtual_desktop_management", 2)
[ 847535.215] wl_registry@2.global(28, "org_kde_kwin_shadow_manager", 2)
[ 847535.217] wl_registry@2.global(29, "org_kde_kwin_dpms_manager", 1)
[ 847535.221] wl_registry@2.global(30, "org_kde_kwin_server_decoration_manager", 1)
[ 847535.225]  -> wl_registry@2.bind(30, "org_kde_kwin_server_decoration_manager", 1, new id [unknown]@11)
[ 847535.227] wl_registry@2.global(31, "kde_output_management_v2", 3)
[ 847535.230] wl_registry@2.global(32, "zxdg_output_manager_v1", 3)
[ 847535.234]  -> wl_registry@2.bind(32, "zxdg_output_manager_v1", 3, new id [unknown]@12)
[ 847535.238]  -> wl_display@1.sync(new id wl_callback@13)
[ 847535.242] wl_registry@2.global(33, "wl_subcompositor", 1)
[ 847535.247]  -> wl_registry@2.bind(33, "wl_subcompositor", 1, new id [unknown]@14)
[ 847535.250] wl_registry@2.global(34, "zxdg_exporter_v2", 1)
[ 847535.254] wl_registry@2.global(35, "zxdg_importer_v2", 1)
[ 847535.257] wl_registry@2.global(38, "xdg_activation_v1", 1)
[ 847535.261]  -> wl_registry@2.bind(38, "xdg_activation_v1", 1, new id [unknown]@15)
[ 847535.264] wl_registry@2.global(40, "wp_content_type_manager_v1", 1)
[ 847535.268] wl_registry@2.global(41, "wp_tearing_control_manager_v1", 1)
[ 847535.270] wl_registry@2.global(43, "wl_drm", 2)
[ 847535.274] wl_registry@2.global(44, "zwp_linux_dmabuf_v1", 4)
[ 847535.277] wl_registry@2.global(46, "kde_output_device_v2", 2)
[ 847535.279] wl_registry@2.global(47, "wl_output", 4)
[ 847535.282]  -> wl_registry@2.bind(47, "wl_output", 2, new id [unknown]@16)
[ 847535.320]  -> zxdg_output_manager_v1@12.get_xdg_output(new id zxdg_output_v1@17, wl_output@16)
[ 847535.325]  -> wl_display@1.sync(new id wl_callback@18)
[ 847535.328] wl_registry@2.global(48, "wp_drm_lease_device_v1", 1)
[ 847535.332] wl_registry@2.global(49, "kde_output_order_v1", 1)
[ 847535.335] wl_registry@2.global(50, "zwp_text_input_manager_v1", 1)
[ 847535.338] wl_registry@2.global(51, "zwp_text_input_manager_v2", 1)
[ 847535.341] wl_registry@2.global(52, "zwp_text_input_manager_v3", 1)
[ 847535.343] wl_registry@2.global(54, "org_kde_kwin_contrast_manager", 2)
[ 847535.347] wl_registry@2.global(55, "org_kde_kwin_blur_manager", 1)
[ 847535.350] wl_registry@2.global(56, "org_kde_kwin_slide_manager", 1)
[ 847535.353] wl_callback@3.done(787)
[ 847535.412]  -> wl_shm@7.create_pool(new id wl_shm_pool@3, fd 48, 4096)
[ 847535.921]  -> wl_shm_pool@3.resize(12288)
[ 847535.955]  -> wl_shm_pool@3.resize(28672)
[ 847535.986]  -> wl_shm_pool@3.resize(61440)
[ 847536.519]  -> wl_shm_pool@3.resize(126976)
[ 847537.263]  -> wl_shm_pool@3.resize(258048)
[ 847538.047]  -> wl_shm_pool@3.resize(520192)
[ 847539.366]  -> wl_shm_pool@3.resize(1044480)
[ 847544.613]  -> wl_registry@2.bind(12, "wl_seat", 5, new id [unknown]@19)
[ 847546.661]  -> wl_compositor@4.create_surface(new id wl_surface@20)
[ 847546.675]  -> zwp_primary_selection_device_manager_v1@10.get_device(new id zwp_primary_selection_device_v1@21, wl_seat@19)
[ 847546.679]  -> wl_data_device_manager@9.get_data_device(new id wl_data_device@22, wl_seat@19)
[ 847546.736]  -> wl_compositor@4.create_surface(new id wl_surface@23)
[ 847546.740]  -> zwp_tablet_manager_v2@5.get_tablet_seat(new id zwp_tablet_seat_v2@24, wl_seat@19)
[ 847546.745]  -> wl_display@1.sync(new id wl_callback@25)
[ 847547.385] wl_display@1.delete_id(13)
[ 847547.397] wl_display@1.delete_id(18)
[ 847547.399] wl_display@1.delete_id(25)
[ 847547.402] wl_shm@7.format(0)
[ 847547.405] wl_shm@7.format(1)
[ 847547.407] wl_shm@7.format(808669761)
[ 847547.410] wl_shm@7.format(808669784)
[ 847547.413] wl_shm@7.format(808665665)
[ 847547.415] wl_shm@7.format(808665688)
[ 847547.418] wl_shm@7.format(942948929)
[ 847547.420] wl_shm@7.format(942948952)
[ 847547.423] org_kde_kwin_server_decoration_manager@11.default_mode(2)
[ 847547.429] wl_callback@13.done(787)
[ 847547.434] wl_output@16.mode(1, 1920, 1080, 60008)
[ 847547.439] wl_output@16.scale(2)
[ 847547.444] wl_output@16.geometry(0, 0, 310, 170, 0, "189YJ140HCA", "eDP-1-unknown", 0)
[ 847547.450] wl_output@16.done()
[ 847547.460] zxdg_output_v1@17.logical_position(0, 0)
[ 847547.464] zxdg_output_v1@17.logical_size(1670, 939)
[ 847547.467] zxdg_output_v1@17.name("eDP-1")
[ 847547.470] zxdg_output_v1@17.description("189YJ140HCA eDP-1-unknown")
[ 847547.474] wl_output@16.done()
[ 847547.478] wl_callback@18.done(787)
[ 847547.481] wl_seat@19.capabilities(7)
[ 847547.485]  -> wl_seat@19.get_pointer(new id wl_pointer@18)
[ 847547.505]  -> zwp_pointer_gestures_v1@8.get_swipe_gesture(new id zwp_pointer_gesture_swipe_v1@13, wl_pointer@18)
[ 847547.508]  -> zwp_pointer_gestures_v1@8.get_pinch_gesture(new id zwp_pointer_gesture_pinch_v1@26, wl_pointer@18)
[ 847547.513]  -> wl_seat@19.get_keyboard(new id wl_keyboard@27)
[ 847547.521]  -> wl_seat@19.get_touch(new id wl_touch@28)
[ 847547.529] wl_seat@19.name("")
[ 847547.533] zwp_tablet_seat_v2@24.tablet_added(new id zwp_tablet_v2@4278190080)
[ 847547.536] zwp_tablet_v2@4278190080.name("04F31234:00 04F3:2A82 Stylus")
[ 847547.540] zwp_tablet_v2@4278190080.id(1267, 10882)
[ 847547.543] zwp_tablet_v2@4278190080.path("/sys/devices/platform/AMDI0010:00/i2c-0/i2c-04F31234:00/0018:04F3:2A82.0004/input/input33/event14")
[ 847547.546] zwp_tablet_v2@4278190080.done()
[ 847547.555]  -> wl_compositor@4.create_surface(new id wl_surface@29)
[ 847547.559] wl_callback@25.done(787)
[ 847547.562]  -> wl_registry@2.bind(6, "xdg_wm_base", 1, new id [unknown]@25)
[ 847588.996]  -> wl_compositor@4.create_surface(new id wl_surface@30)
[ 847610.651]  -> wl_shm@9.create_pool(new id wl_shm_pool@27, fd 68, 2304)
[ 847610.751]  -> wl_shm@9.create_pool(new id wl_shm_pool@25, fd 67, 2304)
[ 847610.797]  -> wl_shm@9.create_pool(new id wl_shm_pool@35, fd 72, 4096)
[ 847611.308]  -> wl_shm_pool@25.resize(6912)
[ 847611.346]  -> wl_shm_pool@27.resize(5568)
[ 847611.397]  -> wl_shm_pool@25.resize(16128)
[ 847611.413]  -> wl_shm_pool@27.resize(12096)
[ 847611.466]  -> wl_shm_pool@25.resize(34560)
[ 847611.570]  -> wl_shm_pool@35.resize(12288)
[ 847611.618]  -> wl_shm_pool@35.resize(28672)
[ 847611.659]  -> wl_shm_pool@35.resize(61440)
[ 847611.756]  -> wl_shm_pool@25.resize(71424)
[ 847611.936]  -> wl_shm_pool@25.resize(145152)
[ 847612.184]  -> wl_shm_pool@35.resize(126976)
[ 847612.509]  -> wl_shm_pool@25.resize(292608)
[ 847612.674]  -> wl_shm_pool@35.resize(258048)
[ 847613.299]  -> wl_shm_pool@35.resize(520192)
[ 847613.547]  -> wl_shm_pool@25.resize(587520)
[ 847614.786]  -> wl_shm_pool@35.resize(1044480)
[36184:0727/013001.138119:ERROR:egl_util.cc(44)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
[36146:0727/013001.139118:WARNING:bluez_dbus_manager.cc(247)] Floss manager not present, cannot set Floss enable/disable.
[ 847616.303] wl_keyboard@27.repeat_info(30, 250)
[ 847616.315] wl_keyboard@27.keymap(1, fd 77, 63261)
[36184:0727/013001.139802:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[ 847639.635]  -> wl_shm_pool@35.destroy()
[36197:0727/013001.176759:ERROR:egl_util.cc(44)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
[36197:0727/013001.179296:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[36212:0727/013001.225343:ERROR:egl_util.cc(44)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
[36212:0727/013001.226885:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[36220:0727/013001.242021:ERROR:egl_util.cc(44)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
[main 2023-07-26T17:30:01.240Z] [File Watcher (node.js)] Request to start watching: /home/weathercold/.config/Code/User (excludes: <none>, includes: <all>),/home/weathercold/.config/Code/User/settings.json (excludes: <none>, includes: <all>)
[36220:0727/013001.243746:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[36227:0727/013001.252002:ERROR:egl_util.cc(44)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
[36227:0727/013001.253548:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[main 2023-07-26T17:30:01.266Z] Starting VS Code
[main 2023-07-26T17:30:01.267Z] from: /nix/store/sj99a8ar02llkydid8kqaz064qrgwl8p-vscode-1.80.1/lib/vscode/resources/app
[main 2023-07-26T17:30:01.267Z] args: {
  _: [],
  diff: false,
  merge: false,
  add: false,
  goto: false,
  'new-window': false,
  'reuse-window': false,
  wait: false,
  help: false,
  'list-extensions': false,
  'show-versions': false,
  'pre-release': false,
  version: false,
  verbose: true,
  status: false,
  'prof-startup': false,
  'no-cached-data': false,
  'prof-v8-extensions': false,
  'disable-extensions': false,
  'disable-gpu': false,
  'disable-chromium-sandbox': false,
  'ms-enable-electron-run-as-node': false,
  telemetry: false,
  debugRenderer: false,
  'enable-smoke-test-driver': false,
  logExtensionHostCommunication: false,
  'skip-release-notes': false,
  'skip-welcome': false,
  'disable-telemetry': false,
  'disable-updates': false,
  'disable-keytar': false,
  'disable-workspace-trust': false,
  'disable-crash-reporter': false,
  'skip-add-to-recently-opened': false,
  'unity-launch': false,
  'open-url': false,
  'file-write': false,
  'file-chmod': false,
  force: false,
  'do-not-sync': false,
  trace: false,
  'force-user-env': false,
  'force-disable-user-env': false,
  'open-devtools': false,
  'disable-gpu-sandbox': false,
  '__enable-file-policy': false,
  'enable-coi': false,
  'no-proxy-server': false,
  'no-sandbox': false,
  nolazy: false,
  'force-renderer-accessibility': false,
  'ignore-certificate-errors': false,
  'allow-insecure-localhost': false,
  'disable-dev-shm-usage': false,
  'profile-temp': false,
  logsPath: '/home/weathercold/.config/Code/logs/20230727T013001'
}
[main 2023-07-26T17:30:01.270Z] Resolving machine identifier...
[main 2023-07-26T17:30:01.270Z] Resolved machine identifier: 12578bb4066a79ee89286d3b7128b4fc7fc4db231d71fab95c0ff4c342117048
[main 2023-07-26T17:30:01.270Z] Main->SharedProcess#connect
[main 2023-07-26T17:30:01.282Z] [File Watcher (node.js)] Started watching: '/home/weathercold/.config/Code/User'
[36234:0727/013001.282769:ERROR:egl_util.cc(44)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
[main 2023-07-26T17:30:01.283Z] [File Watcher (node.js)] Started watching: '/home/weathercold/.config/Code/User/settings.json'
[36234:0727/013001.284065:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[main 2023-07-26T17:30:01.284Z] StorageMainService: creating application storage
[main 2023-07-26T17:30:01.288Z] ElectronURLListener: waiting for window to be ready to handle URLs...
[main 2023-07-26T17:30:01.289Z] lifecycle (main): phase changed (value: 2)
[main 2023-07-26T17:30:01.289Z] windowsManager#open
[main 2023-07-26T17:30:01.295Z] windowsManager#open pathsToOpen [
  {
    workspace: { id: '54d5a947263e606b70de4e555b416f30', uri: [o] },
    type: 2,
    exists: true
  }
]
[main 2023-07-26T17:30:01.296Z] windowsManager#doOpenFolderOrWorkspace {
  folderOrWorkspace: {
    workspace: { id: '54d5a947263e606b70de4e555b416f30', uri: [o] },
    type: 2,
    exists: true
  },
  filesToOpen: undefined
}
[main 2023-07-26T17:30:01.297Z] IPC Object URL: Registered new channel vscode:9887154e-b8a2-4be9-8490-953e3beaffd6.
[main 2023-07-26T17:30:01.297Z] window#validateWindowState: validating window state on 1 display(s) { mode: 0, x: 0, y: 0, width: 1024, height: 768 }
[main 2023-07-26T17:30:01.297Z] window#validateWindowState: 1 monitor working area { x: 0, y: 0, width: 1670, height: 939 }
[main 2023-07-26T17:30:01.298Z] window#ctor: using window state { mode: 0, x: 0, y: 0, width: 1024, height: 768 }
[36241:0727/013001.298013:ERROR:egl_util.cc(44)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
[ 847775.556]  -> wl_compositor@4.create_surface(new id wl_surface@36)
[ 847775.583]  -> wp_viewporter@8.get_viewport(new id wp_viewport@37, wl_surface@36)
[36146:0727/013001.298798:WARNING:wayland_surface.cc(149)] Server doesn't support zcr_alpha_compositing_v1.
[36146:0727/013001.298820:WARNING:wayland_surface.cc(164)] Server doesn't support overlay_prioritizer.
[36146:0727/013001.298829:WARNING:wayland_surface.cc(178)] Server doesn't support surface_augmenter.
[ 847775.637]  -> wp_content_type_manager_v1@23.get_surface_content_type(new id wp_content_type_v1@38, wl_surface@36)
[36146:0727/013001.298844:WARNING:wayland_surface.cc(212)] Server doesn't support zcr_color_management_surface.
[ 847775.688]  -> wl_compositor@4.create_region(new id wl_region@39)
[ 847775.694]  -> wl_region@39.add(0, 0, 1024, 768)
[ 847775.702]  -> wl_surface@36.set_opaque_region(wl_region@39)
[ 847775.707]  -> wl_region@39.destroy()
[36146:0727/013001.299367:WARNING:cursor_loader.cc(133)] Failed to load a platform cursor of type kNull
[ 847776.266]  -> wl_shm@9.create_pool(new id wl_shm_pool@40, fd 68, 16384)
[ 847776.543]  -> wl_shm@9.create_pool(new id wl_shm_pool@41, fd 98, 10000)
[ 847776.555]  -> wl_shm_pool@41.create_buffer(new id wl_buffer@42, 0, 50, 50, 200, 0)
[ 847776.582]  -> wl_shm_pool@41.destroy()
[ 847776.587]  -> wl_surface@33.set_buffer_scale(1)
[36241:0727/013001.300377:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[ 847778.749]  -> wl_shm_pool@40.resize(49152)
[ 847778.808]  -> wl_shm_pool@40.resize(114688)
[ 847778.863]  -> wl_shm_pool@40.resize(245760)
[ 847779.782]  -> wl_shm_pool@40.resize(507904)
[ 847780.724]  -> wl_shm_pool@40.resize(1032192)
[ 847782.507]  -> wl_shm_pool@40.resize(2080768)
[ 847786.921]  -> wl_shm_pool@40.resize(4177920)
[ 847789.796]  -> zwp_primary_selection_device_manager_v1@16.get_device(new id zwp_primary_selection_device_v1@43, wl_seat@10)
[ 847791.217]  -> wl_surface@36.attach(nil, 0, 0)
[ 847791.234]  -> wl_surface@36.commit()
[ 847791.249]  -> xdg_wm_base@6.get_xdg_surface(new id xdg_surface@44, wl_surface@36)
[ 847791.258]  -> xdg_surface@44.get_toplevel(new id xdg_toplevel@45)
[ 847791.263]  -> zxdg_decoration_manager_v1@7.get_toplevel_decoration(new id zxdg_toplevel_decoration_v1@46, xdg_toplevel@45)
[ 847791.268]  -> xdg_toplevel@45.set_app_id("code-url-handler")
[ 847791.272]  -> xdg_toplevel@45.set_title("Visual Studio Code")
[ 847791.274]  -> xdg_toplevel@45.set_min_size(400, 270)
[ 847791.277]  -> xdg_toplevel@45.set_max_size(2147483647, 2147483647)
[ 847791.281]  -> xdg_toplevel@45.unset_maximized()
[ 847791.287]  -> xdg_toplevel@45.set_min_size(400, 270)
[ 847791.290]  -> xdg_toplevel@45.set_max_size(2147483647, 2147483647)
[ 847791.294]  -> zxdg_toplevel_decoration_v1@46.set_mode(1)
[ 847791.298]  -> wl_surface@36.commit()
[ 847791.310]  -> xdg_toplevel@45.set_min_size(400, 270)
[ 847791.313]  -> xdg_toplevel@45.set_max_size(2147483647, 2147483647)
[ 847791.317]  -> xdg_toplevel@45.set_min_size(400, 270)
[ 847791.320]  -> xdg_toplevel@45.set_max_size(2147483647, 2147483647)
[ 847791.324]  -> xdg_toplevel@45.set_maximized()
[ 847791.327]  -> xdg_toplevel@45.set_min_size(400, 270)
[ 847791.330]  -> xdg_toplevel@45.set_max_size(2147483647, 2147483647)
[36146:0727/013001.314576:WARNING:xdg_activation.cc(86)] Cannot activate a window because no active windows found!
[36146:0727/013001.314643:WARNING:xdg_activation.cc(86)] Cannot activate a window because no active windows found!
[36146:0727/013001.314651:WARNING:xdg_activation.cc(86)] Cannot activate a window because no active windows found!
[main 2023-07-26T17:30:01.315Z] Setting proxy to 'http://127.0.0.1:10809', bypassing '127.0.0.1,localhost,<local>'
[main 2023-07-26T17:30:01.316Z] window#load: attempt to load window (id: 1)
[main 2023-07-26T17:30:01.322Z] StorageMainService: creating workspace storage (54d5a947263e606b70de4e555b416f30)
[main 2023-07-26T17:30:01.323Z] windowsManager#open used window count 1 (workspacesToOpen: 0, foldersToOpen: 1, emptyToRestore: 0, emptyToOpen: 0)
[main 2023-07-26T17:30:01.323Z] lifecycle (main): phase changed (value: 3)
[main 2023-07-26T17:30:01.324Z] resolveShellEnv(): skipped (VSCODE_CLI is set)
[main 2023-07-26T17:30:01.324Z] update#ctor - updates are disabled by user preference
[ 847810.924] wl_display@1.delete_id(35)
[ 847810.948] wl_display@1.delete_id(39)
[ 847810.954] wl_display@1.delete_id(41)
[ 847810.961] wl_keyboard@3.repeat_info(30, 250)
[ 847810.969] wl_keyboard@3.keymap(1, fd 111, 63261)
[ 847814.277] zxdg_toplevel_decoration_v1@46.configure(1)
[ 847814.311] xdg_toplevel@45.configure(1670, 877, array[20])
[ 847814.329]  -> xdg_toplevel@45.set_min_size(400, 270)
[ 847814.334]  -> xdg_toplevel@45.set_max_size(2147483647, 2147483647)
[ 847814.369] xdg_surface@44.configure(788)
</pre>

The errors `Failed to load GLES library` and `Exiting GPU process due to errors during initialization` disappear if I pass `--disable-gpu`. However, they don't prevent VSCode from starting successfully (when it does). This indicates that the two errors are probably not related.

> Another workaround is opening code into a different folder via the CLI (code /some/path).

Cannot consistently reproduce.
