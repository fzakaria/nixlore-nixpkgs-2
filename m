From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendungeons: unbreak
Date: Tue, 24 Nov 2020 20:35:07 +0000
Message-ID: <104184.c733218978@nixpkgs.nixlore.dev>
In-Reply-To: <104184@nixpkgs.nixlore.dev>
References: <104184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104184#issuecomment-733218978
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It segfaults on startup:
```
plugins.cfg path is: /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/etc/opendungeons/plugins.cfg
User data path is: /home/symphorien/.local/share/opendungeons/
User config path is: /home/symphorien/.config/opendungeons/
(21:33:54) (ODApplication) [NORMAL] Creating OGRE::Root instance; Plugins path: /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/etc/opendungeons/plugins.cfg
Creating resource group General
Creating resource group Internal
Creating resource group Autodetect
SceneManagerFactory for type 'DefaultSceneManager' registered.
Registering ResourceManager for type Material
Registering ResourceManager for type Mesh
Registering ResourceManager for type Skeleton
MovableObjectFactory for type 'ParticleSystem' registered.
ArchiveFactory for archive type FileSystem registered.
ArchiveFactory for archive type Zip registered.
ArchiveFactory for archive type EmbeddedZip registered.
DDS codec registering
FreeImage version: 3.18.0
This program uses FreeImage, a free, open source image library supporting all common bitmap formats. See http://freeimage.sourceforge.net for details
Supported formats: bmp,ico,jpg,jif,jpeg,jpe,jng,koa,iff,lbm,mng,pbm,pbm,pcd,pcx,pgm,pgm,png,ppm,ppm,ras,tga,targa,tif,tiff,wap,wbmp,wbm,psd,psb,cut,xbm,xpm,gif,hdr,g3,sgi,rgb,rgba,bw,exr,j2k,j2c,jp2,pfm,pct,pict,pic,3fr,arw,bay,bmq,cap,cine,cr2,crw,cs1,dc2,dcr,drf,dsc,dng,erf,fff,ia,iiq,k25,kc2,kdc,mdc,mef,mos,mrw,nef,nrw,orf,pef,ptx,pxn,qtk,raf,raw,rdc,rw2,rwl,rwz,sr2,srf,srw,sti,x3f,webp,jxr,wdp,hdp
Registering ResourceManager for type HighLevelGpuProgram
Registering ResourceManager for type Compositor
MovableObjectFactory for type 'Entity' registered.
MovableObjectFactory for type 'Light' registered.
MovableObjectFactory for type 'BillboardSet' registered.
MovableObjectFactory for type 'ManualObject' registered.
MovableObjectFactory for type 'BillboardChain' registered.
MovableObjectFactory for type 'RibbonTrail' registered.
Loading library /nix/store/n36ykzn544xg5rqinvgl5ww74ywhnhir-ogre-1.9.1/lib/OGRE/RenderSystem_GL
Installing plugin: GL RenderSystem
OpenGL Rendering Subsystem created.
Plugin successfully installed
Loading library /nix/store/n36ykzn544xg5rqinvgl5ww74ywhnhir-ogre-1.9.1/lib/OGRE/Plugin_ParticleFX
Installing plugin: ParticleFX
Particle Emitter Type 'Point' registered
Particle Emitter Type 'Box' registered
Particle Emitter Type 'Ellipsoid' registered
Particle Emitter Type 'Cylinder' registered
Particle Emitter Type 'Ring' registered
Particle Emitter Type 'HollowEllipsoid' registered
Particle Affector Type 'LinearForce' registered
Particle Affector Type 'ColourFader' registered
Particle Affector Type 'ColourFader2' registered
Particle Affector Type 'ColourImage' registered
Particle Affector Type 'ColourInterpolator' registered
Particle Affector Type 'Scaler' registered
Particle Affector Type 'Rotator' registered
Particle Affector Type 'DirectionRandomiser' registered
Particle Affector Type 'DeflectorPlane' registered
Plugin successfully installed
Loading library /nix/store/n36ykzn544xg5rqinvgl5ww74ywhnhir-ogre-1.9.1/lib/OGRE/Plugin_OctreeSceneManager
Installing plugin: Octree Scene Manager
Plugin successfully installed
*-*-* OGRE Initialising
*-*-* Version 1.9.0 (Ghadamon)
(21:33:54) (ConfigManager) [NORMAL] Load creature definition file: /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/config/creatures.cfg
(21:33:54) (ConfigManager) [NORMAL] Load weapon definition file: /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/config/equipments.cfg
(21:33:54) (ConfigManager) [NORMAL] Load creature spawn conditions file: /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/config/spawnconditions.cfg
(21:33:54) (ConfigManager) [NORMAL] Load factions file: /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/config/factions.cfg
(21:33:54) (ConfigManager) [NORMAL] Load Rooms file: /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/config/rooms.cfg
(21:33:54) (ConfigManager) [NORMAL] Load traps file: /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/config/traps.cfg
(21:33:54) (ConfigManager) [NORMAL] Load Spell config file: /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/config/spells.cfg
(21:33:54) (ConfigManager) [NORMAL] Load Skills file: /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/config/skills.cfg
(21:33:54) (ConfigManager) [NORMAL] Load Tilesets file: /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/config/tilesets.cfg
(21:33:54) (ConfigManager) [NORMAL] Load user config file: /home/symphorien/.config/opendungeons/config.cfg
(21:33:54) (Helper) [WARNING] (Helper.cpp:170) File not found=/home/symphorien/.config/opendungeons/config.cfg
(21:33:54) (ConfigManager) [NORMAL] Couldn't read /home/symphorien/.config/opendungeons/config.cfg
(21:33:54) (ConfigManager) [NORMAL] Keeper voice found=Default
(21:33:54) (ConfigManager) [NORMAL] Keeper voice found=KeeperGroan
OverlayElementFactory for type Panel registered.
OverlayElementFactory for type BorderPanel registered.
OverlayElementFactory for type TextArea registered.
Registering ResourceManager for type Font
CPU Identifier & Features
-------------------------
 *   CPU ID: GenuineIntel: Intel(R) Xeon(R) E-2176M  CPU @ 2.70GHz
 *      SSE: yes
 *     SSE2: yes
 *     SSE3: yes
 *      MMX: yes
 *   MMXEXT: yes
 *    3DNOW: no
 * 3DNOWEXT: no
 *     CMOV: yes
 *      TSC: yes
 *      FPU: yes
 *      PRO: yes
 *       HT: no
-------------------------
******************************
*** Starting GLX Subsystem ***
******************************
Registering ResourceManager for type Texture
GLRenderSystem::_createRenderWindow "OpenDungeons 0.7.1", 1920x1080 fullscreen  miscParams: FSAA=0 displayFrequency=60 Hz gamma=No vsync=No 
GLXWindow::create used FBConfigID = 624
GL_VERSION = 4.6 (Compatibility Profile) Mesa 20.1.7
GL_VENDOR = Intel
GL_RENDERER = Mesa Intel(R) UHD Graphics P630 (CFL GT2)
GL_EXTENSIONS = GL_ARB_multisample GL_EXT_abgr GL_EXT_bgra GL_EXT_blend_color GL_EXT_blend_minmax GL_EXT_blend_subtract GL_EXT_copy_texture GL_EXT_subtexture GL_EXT_texture_object GL_EXT_vertex_array GL_EXT_compiled_vertex_array GL_EXT_texture GL_EXT_texture3D GL_IBM_rasterpos_clip GL_ARB_point_parameters GL_EXT_draw_range_elements GL_EXT_packed_pixels GL_EXT_point_parameters GL_EXT_rescale_normal GL_EXT_separate_specular_color GL_EXT_texture_edge_clamp GL_SGIS_generate_mipmap GL_SGIS_texture_border_clamp GL_SGIS_texture_edge_clamp GL_SGIS_texture_lod GL_ARB_framebuffer_sRGB GL_ARB_multitexture GL_EXT_framebuffer_sRGB GL_IBM_multimode_draw_arrays GL_IBM_texture_mirrored_repeat GL_3DFX_texture_compression_FXT1 GL_ARB_texture_cube_map GL_ARB_texture_env_add GL_ARB_transpose_matrix GL_EXT_blend_func_separate GL_EXT_fog_coord GL_EXT_multi_draw_arrays GL_EXT_secondary_color GL_EXT_texture_env_add GL_EXT_texture_filter_anisotropic GL_EXT_texture_lod_bias GL_INGR_blend_func_separate GL_NV_blend_square GL_NV_light_max_exponent GL_NV_texgen_reflection GL_NV_texture_env_combine4 GL_S3_s3tc GL_SUN_multi_draw_arrays GL_ARB_texture_border_clamp GL_ARB_texture_compression GL_EXT_framebuffer_object GL_EXT_texture_compression_s3tc GL_EXT_texture_env_combine GL_EXT_texture_env_dot3 GL_MESA_window_pos GL_NV_packed_depth_stencil GL_NV_texture_rectangle GL_ARB_depth_texture GL_ARB_occlusion_query GL_ARB_shadow GL_ARB_texture_env_combine GL_ARB_texture_env_crossbar GL_ARB_texture_env_dot3 GL_ARB_texture_mirrored_repeat GL_ARB_window_pos GL_ATI_fragment_shader GL_EXT_stencil_two_side GL_EXT_texture_cube_map GL_NV_depth_clamp GL_NV_fog_distance GL_APPLE_packed_pixels GL_ARB_draw_buffers GL_ARB_fragment_program GL_ARB_fragment_shader GL_ARB_shader_objects GL_ARB_vertex_program GL_ARB_vertex_shader GL_ATI_draw_buffers GL_ATI_texture_env_combine3 GL_ATI_texture_float GL_EXT_shadow_funcs GL_EXT_stencil_wrap GL_MESA_pack_invert GL_NV_primitive_restart GL_ARB_depth_clamp GL_ARB_fragment_program_shadow GL_ARB_half_float_pixel GL_ARB_occlusion_query2 GL_ARB_point_sprite GL_ARB_shading_language_100 GL_ARB_sync GL_ARB_texture_non_power_of_two GL_ARB_vertex_buffer_object GL_ATI_blend_equation_separate GL_EXT_blend_equation_separate GL_OES_read_format GL_ARB_color_buffer_float GL_ARB_pixel_buffer_object GL_ARB_texture_compression_rgtc GL_ARB_texture_float GL_ARB_texture_rectangle GL_EXT_packed_float GL_EXT_pixel_buffer_object GL_EXT_texture_compression_dxt1 GL_EXT_texture_compression_rgtc GL_EXT_texture_rectangle GL_EXT_texture_sRGB GL_EXT_texture_shared_exponent GL_ARB_framebuffer_object GL_EXT_framebuffer_blit GL_EXT_framebuffer_multisample GL_EXT_packed_depth_stencil GL_ARB_vertex_array_object GL_ATI_separate_stencil GL_EXT_draw_buffers2 GL_EXT_draw_instanced GL_EXT_gpu_program_parameters GL_EXT_gpu_shader4 GL_EXT_texture_array GL_EXT_texture_integer GL_EXT_texture_sRGB_decode GL_EXT_timer_query GL_OES_EGL_image GL_AMD_performance_monitor GL_EXT_texture_buffer_object GL_AMD_texture_texture4 GL_ARB_copy_buffer GL_ARB_depth_buffer_float GL_ARB_draw_instanced GL_ARB_half_float_vertex GL_ARB_instanced_arrays GL_ARB_map_buffer_range GL_ARB_texture_buffer_object GL_ARB_texture_rg GL_ARB_texture_swizzle GL_ARB_vertex_array_bgra GL_EXT_texture_swizzle GL_EXT_vertex_array_bgra GL_NV_conditional_render GL_AMD_conservative_depth GL_AMD_depth_clamp_separate GL_AMD_draw_buffers_blend GL_AMD_seamless_cubemap_per_texture GL_AMD_shader_stencil_export GL_ARB_ES2_compatibility GL_ARB_blend_func_extended GL_ARB_compatibility GL_ARB_debug_output GL_ARB_draw_buffers_blend GL_ARB_draw_elements_base_vertex GL_ARB_explicit_attrib_location GL_ARB_fragment_coord_conventions GL_ARB_provoking_vertex GL_ARB_sample_shading GL_ARB_sampler_objects GL_ARB_seamless_cube_map GL_ARB_shader_stencil_export GL_ARB_shader_texture_lod GL_ARB_tessellation_shader GL_ARB_texture_buffer_object_rgb32 GL_ARB_texture_cube_map_array GL_ARB_texture_gather GL_ARB_texture_multisample GL_ARB_texture_query_lod GL_ARB_texture_rgb10_a2ui GL_ARB_uniform_buffer_object GL_ARB_vertex_type_2_10_10_10_rev GL_EXT_provoking_vertex GL_EXT_texture_snorm GL_MESA_texture_signed_rgba GL_NV_copy_image GL_NV_texture_barrier GL_ARB_draw_indirect GL_ARB_get_program_binary GL_ARB_gpu_shader5 GL_ARB_gpu_shader_fp64 GL_ARB_robustness GL_ARB_separate_shader_objects GL_ARB_shader_bit_encoding GL_ARB_shader_precision GL_ARB_shader_subroutine GL_ARB_texture_compression_bptc GL_ARB_timer_query GL_ARB_transform_feedback2 GL_ARB_transform_feedback3 GL_ARB_vertex_attrib_64bit GL_ARB_viewport_array GL_EXT_direct_state_access GL_EXT_vertex_attrib_64bit GL_AMD_multi_draw_indirect GL_ANGLE_texture_compression_dxt3 GL_ANGLE_texture_compression_dxt5 GL_ARB_base_instance GL_ARB_compressed_texture_pixel_storage GL_ARB_conservative_depth GL_ARB_internalformat_query GL_ARB_map_buffer_alignment GL_ARB_shader_atomic_counters GL_ARB_shader_image_load_store GL_ARB_shading_language_420pack GL_ARB_shading_language_packing GL_ARB_texture_storage GL_ARB_transform_feedback_instanced GL_EXT_framebuffer_multisample_blit_scaled GL_EXT_transform_feedback GL_AMD_query_buffer_object GL_AMD_shader_trinary_minmax GL_AMD_vertex_shader_layer GL_AMD_vertex_shader_viewport_index GL_ARB_ES3_compatibility GL_ARB_arrays_of_arrays GL_ARB_clear_buffer_object GL_ARB_compute_shader GL_ARB_copy_image GL_ARB_explicit_uniform_location GL_ARB_fragment_layer_viewport GL_ARB_framebuffer_no_attachments GL_ARB_invalidate_subdata GL_ARB_multi_draw_indirect GL_ARB_program_interface_query GL_ARB_robust_buffer_access_behavior GL_ARB_shader_image_size GL_ARB_shader_storage_buffer_object GL_ARB_stencil_texturing GL_ARB_texture_buffer_range GL_ARB_texture_query_levels GL_ARB_texture_storage_multisample GL_ARB_texture_view GL_ARB_vertex_attrib_binding GL_KHR_debug GL_KHR_robustness GL_KHR_texture_compression_astc_ldr GL_AMD_pinned_memory GL_ARB_buffer_storage GL_ARB_clear_texture GL_ARB_enhanced_layouts GL_ARB_indirect_parameters GL_ARB_internalformat_query2 GL_ARB_multi_bind GL_ARB_query_buffer_object GL_ARB_seamless_cubemap_per_texture GL_ARB_shader_draw_parameters GL_ARB_shader_group_vote GL_ARB_shading_language_include GL_ARB_texture_mirror_clamp_to_edge GL_ARB_texture_stencil8 GL_ARB_vertex_type_10f_11f_11f_rev GL_EXT_shader_framebuffer_fetch GL_EXT_shader_integer_mix GL_INTEL_performance_query GL_ARB_ES3_1_compatibility GL_ARB_clip_control GL_ARB_conditional_render_inverted GL_ARB_cull_distance GL_ARB_derivative_control GL_ARB_direct_state_access GL_ARB_get_texture_sub_image GL_ARB_pipeline_statistics_query GL_ARB_shader_texture_image_samples GL_ARB_texture_barrier GL_ARB_transform_feedback_overflow_query GL_EXT_polygon_offset_clamp GL_KHR_blend_equation_advanced GL_KHR_blend_equation_advanced_coherent GL_KHR_context_flush_control GL_KHR_robust_buffer_access_behavior GL_ARB_fragment_shader_interlock GL_ARB_gpu_shader_int64 GL_ARB_parallel_shader_compile GL_ARB_post_depth_coverage GL_ARB_shader_atomic_counter_ops GL_ARB_shader_ballot GL_ARB_shader_clock GL_ARB_shader_viewport_layer_array GL_EXT_shader_samples_identical GL_KHR_no_error GL_KHR_texture_compression_astc_sliced_3d GL_NV_fragment_shader_interlock GL_ARB_gl_spirv GL_ARB_spirv_extensions GL_MESA_shader_integer_functions GL_ARB_polygon_offset_clamp GL_ARB_texture_filter_anisotropic GL_KHR_parallel_shader_compile GL_EXT_EGL_image_storage GL_EXT_shader_framebuffer_fetch_non_coherent GL_EXT_texture_sRGB_R8 GL_EXT_texture_shadow_lod GL_INTEL_blackhole_render GL_INTEL_shader_atomic_float_minmax GL_INTEL_shader_integer_functions2 GL_MESA_framebuffer_flip_y GL_NV_compute_shader_derivatives GL_EXT_EGL_sync GL_EXT_demote_to_helper_invocation 
Supported GLX extensions: GLX_ARB_create_context GLX_ARB_create_context_no_error GLX_ARB_create_context_profile GLX_ARB_create_context_robustness GLX_ARB_fbconfig_float GLX_ARB_framebuffer_sRGB GLX_ARB_get_proc_address GLX_ARB_multisample GLX_EXT_buffer_age GLX_EXT_create_context_es2_profile GLX_EXT_create_context_es_profile GLX_EXT_fbconfig_packed_float GLX_EXT_framebuffer_sRGB GLX_EXT_import_context GLX_EXT_texture_from_pixmap GLX_EXT_visual_info GLX_EXT_visual_rating GLX_INTEL_swap_event GLX_MESA_copy_sub_buffer GLX_MESA_query_renderer GLX_MESA_swap_control GLX_OML_swap_method GLX_OML_sync_control GLX_SGIS_multisample GLX_SGIX_fbconfig GLX_SGIX_pbuffer GLX_SGIX_visual_select_group GLX_SGI_make_current_read GLX_SGI_swap_control GLX_SGI_video_sync 
***************************
*** GL Renderer Started ***
***************************
Registering ResourceManager for type GpuProgram
GLSL support detected
GL: Using GL_EXT_framebuffer_object for rendering to textures (best)
FBO PF_UNKNOWN depth/stencil support: D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_L8 depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_L16 depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_A8 depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_R5G6B5 depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_B5G6R5 depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_A4R4G4B4 depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_A1R5G5B5 depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_R8G8B8 depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_B8G8R8 depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_A8R8G8B8 depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_B8G8R8A8 depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_A2R10G10B10 depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_A2B10G10R10 depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_FLOAT16_RGB depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_FLOAT16_RGBA depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_FLOAT32_RGB depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_FLOAT32_RGBA depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_X8R8G8B8 depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_X8B8G8R8 depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_SHORT_RGBA depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_R3G3B2 depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_FLOAT16_R depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_FLOAT32_R depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
FBO PF_SHORT_RGB depth/stencil support: D0S0 D0S1 D0S4 D0S8 D0S16 D16S0 D24S0 D32S0 Packed-D24S8 
[GL] : Valid FBO targets PF_UNKNOWN PF_L8 PF_L16 PF_A8 PF_R5G6B5 PF_B5G6R5 PF_A4R4G4B4 PF_A1R5G5B5 PF_R8G8B8 PF_B8G8R8 PF_A8R8G8B8 PF_B8G8R8A8 PF_A2R10G10B10 PF_A2B10G10R10 PF_FLOAT16_RGB PF_FLOAT16_RGBA PF_FLOAT32_RGB PF_FLOAT32_RGBA PF_X8R8G8B8 PF_X8B8G8R8 PF_SHORT_RGBA PF_R3G3B2 PF_FLOAT16_R PF_FLOAT32_R PF_SHORT_RGB 
RenderSystem capabilities
-------------------------
RenderSystem Name: OpenGL Rendering Subsystem
GPU Vendor: intel
Device Name: Mesa Intel(R) UHD Graphics P630 (CFL GT2)
Driver Version: 4.6.0.0
 * Fixed function pipeline: yes
 * Hardware generation of mipmaps: no
 * Texture blending: yes
 * Anisotropic texture filtering: yes
 * Dot product texture operation: yes
 * Cube mapping: yes
 * Hardware stencil buffer: yes
   - Stencil depth: 8
   - Two sided stencil support: yes
   - Wrap stencil values: yes
 * Hardware vertex / index buffers: yes
 * 32-bit index buffers: yes
 * Vertex programs: yes
 * Number of floating-point constants for vertex programs: 2048
 * Number of integer constants for vertex programs: 0
 * Number of boolean constants for vertex programs: 0
 * Fragment programs: yes
 * Number of floating-point constants for fragment programs: 2048
 * Number of integer constants for fragment programs: 0
 * Number of boolean constants for fragment programs: 0
 * Geometry programs: no
 * Number of floating-point constants for geometry programs: 0
 * Number of integer constants for geometry programs: 13688
 * Number of boolean constants for geometry programs: 28306
 * Tesselation Hull programs: no
 * Number of floating-point constants for tesselation hull programs: 0
 * Number of integer constants for tesselation hull programs: 0
 * Number of boolean constants for tesselation hull programs: 0
 * Tesselation Domain programs: no
 * Number of floating-point constants for tesselation domain programs: 0
 * Number of integer constants for tesselation domain programs: 13784
 * Number of boolean constants for tesselation domain programs: 28306
 * Compute programs: no
 * Number of floating-point constants for compute programs: 32563
 * Number of integer constants for compute programs: 0
 * Number of boolean constants for compute programs: 1
 * Supported Shader Profiles: arbfp1 arbvp1 glsl glsl100 glsl110 glsl120 ps_1_1 ps_1_2 ps_1_3 ps_1_4
 * Texture Compression: yes
   - DXT: yes
   - VTC: no
   - PVRTC: no
   - ATC: no
   - ETC1: no
   - ETC2: no
   - BC4/BC5: no
   - BC6H/BC7: no
 * Scissor Rectangle: yes
 * Hardware Occlusion Query: yes
 * User clip planes: yes
 * VET_UBYTE4 vertex element type: yes
 * Infinite far plane projection: yes
 * Hardware render-to-texture: yes
 * Floating point textures: yes
 * Non-power-of-two textures: yes
 * 1d textures: yes
 * Volume textures: yes
 * Multiple Render Targets: 8
   - With different bit depths: yes
 * Point Sprites: yes
 * Extended point parameters: yes
 * Max Point Size: 255
 * Vertex texture fetch: yes
 * Number of world matrices: 0
 * Number of texture units: 16
 * Stencil buffer depth: 8
 * Number of vertex blend matrices: 0
   - Max vertex textures: 32
   - Vertex textures shared: yes
 * Render to Vertex Buffer : no
 * Hardware Atomic Counters: no
 * GL 1.5 without VBO workaround: no
 * Frame Buffer objects: yes
 * Frame Buffer objects (ARB extension): no
 * Frame Buffer objects (ATI extension): no
 * PBuffer support: yes
 * GL 1.5 without HW-occlusion workaround: no
 * Vertex Array Objects: no
 * Separate shader objects: no
DefaultWorkQueue('Root') initialising on thread 7f336f249cc0.
DefaultWorkQueue('Root')::WorkerFunc - thread 7f33691e3640 starting.
DefaultWorkQueue('Root')::WorkerFunc - thread 7f335e877640 starting.
DefaultWorkQueue('Root')::WorkerFunc - thread 7f335d875640 starting.
DefaultWorkQueue('Root')::WorkerFunc - thread 7f335c873640 starting.
DefaultWorkQueue('Root')::WorkerFunc - thread 7f33689e2640 starting.
DefaultWorkQueue('Root')::WorkerFunc - thread 7f335b871640 starting.
DefaultWorkQueue('Root')::WorkerFunc - thread 7f335b070640 starting.
Particle Renderer Type 'billboard' registered
DefaultWorkQueue('Root')::WorkerFunc - thread 7f335d074640 starting.
DefaultWorkQueue('Root')::WorkerFunc - thread 7f335c072640 starting.
DefaultWorkQueue('Root')::WorkerFunc - thread 7f335a86f640 starting.
DefaultWorkQueue('Root')::WorkerFunc - thread 7f335f078640 starting.
DefaultWorkQueue('Root')::WorkerFunc - thread 7f335e076640 starting.
SceneManagerFactory for type 'OctreeSceneManager' registered.
Creating resource group GUI
Added resource location '/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/gui' of type 'FileSystem' to resource group 'GUI' with recursive option
Added resource location '/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/gui/fonts' of type 'FileSystem' to resource group 'GUI' with recursive option
Added resource location '/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/gui/schemas' of type 'FileSystem' to resource group 'GUI' with recursive option
Creating resource group Graphics
Added resource location '/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/materials/RTShaderLib' of type 'FileSystem' to resource group 'Graphics' with recursive option
Added resource location '/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/materials/RTShaderLib/materials' of type 'FileSystem' to resource group 'Graphics' with recursive option
Added resource location '/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/materials/scripts' of type 'FileSystem' to resource group 'Graphics' with recursive option
Added resource location '/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/materials/textures' of type 'FileSystem' to resource group 'Graphics' with recursive option
Added resource location '/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/models' of type 'FileSystem' to resource group 'Graphics' with recursive option
Added resource location '/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/particles' of type 'FileSystem' to resource group 'Graphics' with recursive option
Creating resource group Music
Added resource location '/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/music' of type 'FileSystem' to resource group 'Music' with recursive option
Creating resource group Sound
Added resource location '/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds' of type 'FileSystem' to resource group 'Sound' with recursive option
(21:33:54) (ResourceManager) [NORMAL] Supported shader version is: 460
Added resource location '/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/materials/RTShaderLib/GLSL' of type 'FileSystem' to resource group 'Graphics'
Added resource location '/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/materials/RTShaderLib/GLSL/130' of type 'FileSystem' to resource group 'Graphics'
Parsing scripts for resource group Autodetect
Finished parsing scripts for resource group Autodetect
Creating resources for group Autodetect
All done
Parsing scripts for resource group GUI
Parsing script fonts/ogrefonts.fontdef
Parsing script ogrefonts.fontdef
Finished parsing scripts for resource group GUI
Creating resources for group GUI
All done
Parsing scripts for resource group General
Finished parsing scripts for resource group General
Creating resources for group General
All done
Parsing scripts for resource group Graphics
Parsing script materials/DualQuaternionSkinning_Shadow.material
Parsing script materials/HardwareSkinningShadow.material
Parsing script materials/TriplanarTexturing.material
Parsing script materials/RTShaderSystem.material
Parsing script DualQuaternionSkinning_Shadow.material
Parsing script HardwareSkinningShadow.material
Parsing script TriplanarTexturing.material
Parsing script RTShaderSystem.material
Parsing script Adventurer.material
Parsing script AdventurerBed.material
Parsing script Anvil.material
Parsing script Arena.material
Parsing script ArrowProjectile.material
Parsing script BasicAxe.material
Parsing script BasicHammer.material
Parsing script BasicShield.material
Parsing script BasicSword.material
Parsing script Bed.material
Parsing script Bookcase.material
Parsing script Bookshelf.material
Parsing script Boulder.material
Parsing script Bow.material
Parsing script Cannon.material
Parsing script Cannonball.material
Parsing script CasinoPokerTable.material
Parsing script CasinoWallBeer.material
Parsing script CaveHornetBody.material
Parsing script CaveHornetWings.material
Parsing script CelticCross.material
Parsing script Chicken.material
Parsing script ChickenCoop.material
Parsing script Chimney.material
Parsing script Claimed.material
Parsing script Claimedwall.material
Parsing script CreatureOverlay.material
Parsing script CreatureOverlayStatus.material
Parsing script Crossbow.material
Parsing script Crypt.material
Parsing script Cultist.material
Parsing script DCW0000.material
Parsing script DCW0100.material
Parsing script DCW0101.material
Parsing script DCW0110.material
Parsing script DCW1110.material
Parsing script DCW1111.material
Parsing script DarkElf.material
Parsing script Defender.material
Parsing script DefenderWeapon.material
Parsing script Dirt.material
Parsing script Dojo.material
Parsing script Dormitory.material
Parsing script Dragon.material
Parsing script DragonBed.material
Parsing script DungeonTemple.material
Parsing script Dwarf1.material
Parsing script Dwarf2.material
Parsing script Elf.material
Parsing script Farm.material
Parsing script Flame.material
Parsing script FlyingSkull.material
Parsing script Forge.material
Parsing script Foundry.material
Parsing script GemFull.material
Parsing script GemGround.material
Parsing script Gnome.material
Parsing script GoblinBed.material
Parsing script GoblinBody.material
Parsing script GoblinKnife.material
Parsing script Gold.material
Parsing script GoldGround.material
Parsing script Goldstacks.material
Parsing script Grimoire.material
Parsing script Grindstone.material
Parsing script Hammock.material
Parsing script ImpBed.material
Parsing script Keeperhand.material
Parsing script Knight.material
Parsing script KnightCoffin.material
Parsing script KnightStatue.material
Parsing script KnightStatue2.material
Parsing script Kobold.material
Parsing script Kreatur.material
Parsing script Lamp.material
Parsing script Lava.material
Parsing script LavaSpawn.material
Parsing script Library.material
Parsing script Lizardman.material
Parsing script LizardmanBed.material
Parsing script Longsword.material
Parsing script MissileMagic.material
Parsing script Monk.material
Parsing script MysteryBox.material
Parsing script NatureMonster.material
Parsing script Orc.material
Parsing script OrcBed.material
Parsing script PitDemon.material
Parsing script Podium.material
Parsing script Portal.material
Parsing script PortalVortex.material
Parsing script Prison.material
Parsing script RangerBed.material
Parsing script Rat.material
Parsing script ReflMetal.material
Parsing script Roach.material
Parsing script Rock.material
Parsing script Roulette.material
Parsing script Roundshield.material
Parsing script RunelordDwarf.material
Parsing script Scarab.material
Parsing script Skull_Monster.material
Parsing script Slime.material
Parsing script SmallSpider.material
Parsing script SpellCreatureDefense.material
Parsing script SpellCreatureExplosion.material
Parsing script SpellCreatureHaste.material
Parsing script SpellCreatureHeal.material
Parsing script SpellCreatureSlow.material
Parsing script SpellCreatureStrength.material
Parsing script SpellCreatureWeak.material
Parsing script Spider.material
Parsing script SpiderBed.material
Parsing script SpiderBedWeb.material
Parsing script Spiketrap.material
Parsing script Staff.material
Parsing script StoneBridge.material
Parsing script StoneCoffin.material
Parsing script T2HammerGood.material
Parsing script T2ShieldEvil.material
Parsing script T2ShieldGood.material
Parsing script T2SwordGood.material
Parsing script T3HammerGood.material
Parsing script T3ShieldEvil.material
Parsing script T3ShieldGood.material
Parsing script T3SwordGood.material
Parsing script T4HammerGood.material
Parsing script T4ShieldEvil.material
Parsing script T4ShieldGood.material
Parsing script T4SwordGood.material
Parsing script TentacleAlbine.material
Parsing script TentacleBed.material
Parsing script TentacleGreen.material
Parsing script TortureObject.material
Parsing script TrainingDummy1.material
Parsing script TrainingDummy2.material
Parsing script TrainingDummy3.material
Parsing script TrainingDummy4.material
Parsing script Treasury.material
Parsing script Troll.material
Parsing script TrollBed.material
Parsing script TrollRock.material
Parsing script WarBanner.material
Parsing script WarBannerAlpha.material
Parsing script Water.material
Parsing script WeaponShield1.material
Parsing script WeaponShield2.material
Parsing script Wizard.material
Parsing script WoodBridge.material
Parsing script WoodenDoor.material
Parsing script Workshop.material
Parsing script WorkshopMachine1.material
Parsing script WorkshopMachine2.material
Parsing script Wyvern.material
Parsing script undead Army.material
Parsing script Flame.particle
Parsing script MissileMagic.particle
Parsing script SpellCreatureDefense.particle
Parsing script SpellCreatureExplosion.particle
Parsing script SpellCreatureHaste.particle
Parsing script SpellCreatureHeal.particle
Parsing script SpellCreatureSlow.particle
Parsing script SpellCreatureStrength.particle
Parsing script SpellCreatureWeak.particle
Finished parsing scripts for resource group Graphics
Creating resources for group Graphics
All done
Parsing scripts for resource group Internal
Finished parsing scripts for resource group Internal
Creating resources for group Internal
All done
Parsing scripts for resource group Music
Finished parsing scripts for resource group Music
Creating resources for group Music
All done
Parsing scripts for resource group Sound
Finished parsing scripts for resource group Sound
Creating resources for group Sound
All done
(21:33:54) (MusicPlayer) [NORMAL] Loading music...
(21:33:54) (MusicPlayer) [NORMAL] Loading: OpenDungeonsMainTheme_pZi.ogg
(21:33:54) (MusicPlayer) [NORMAL] Loading: Searching_yd.ogg
(21:33:54) (MusicPlayer) [NORMAL] Loading: TheDarkAmulet_MP.ogg
(21:33:54) (MusicPlayer) [NORMAL] Music loading done
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Attack, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Attack/SwordBlock01.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Attack, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Attack/SwordBlock02.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Attack, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Attack/SwordBlock03.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Attack, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Attack/SwordBlock04.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Attack, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Attack/SwordBlock05.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Attack, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Attack/SwordBlock06.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Attack, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Attack/SwordBlock07.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Die, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Die/die1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Dig, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Dig/Digging01.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Dig, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Dig/Digging02.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Dig, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Dig/Digging03.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Dig, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Dig/Digging04.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Dig, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Dig/Digging05.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Dig, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Dig/Digging06.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Dig, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Dig/Digging07.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Dig, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Dig/Digging08.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Dig, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Dig/Digging09.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Dig, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Dig/Digging10.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Dig, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Dig/Digging11.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Dig, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Dig/Digging12.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Dig, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Dig/Digging13.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Dig, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Dig/Digging14.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Dig, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Dig/Digging15.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Dig, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Dig/Digging16.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Dig, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Dig/Digging17.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Dig, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Dig/Digging18.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Drop, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Drop/falling1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Pickup, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Pickup/inventory1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Pickup, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Pickup/inventory2.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-10.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-11.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-12.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-13.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-14.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-15.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-16.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-17.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-18.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-19.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-2.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-20.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-21.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-22.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-23.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-24.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-3.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-4.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-5.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-6.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-7.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-8.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Default/Slap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Default/Slap/zombie-9.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Creatures/Keeper/Workers/Die, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Creatures/Keeper/Workers/Die/die1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Game/BuildRoom, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Game/BuildRoom/default_build_room.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Game/BuildTrap, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Game/BuildTrap/default_build_trap.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Game/ClaimTile, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Game/ClaimTile/Claim01.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Game/RocksFalling, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Game/RocksFalling/RocksFalling01.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Game/RocksFalling, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Game/RocksFalling/RocksFalling02.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Game/RocksFalling, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Game/RocksFalling/RocksFalling03.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Game/RocksFalling, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Game/RocksFalling/RocksFalling04.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Game/RocksFalling, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Game/RocksFalling/RocksFalling05.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Game/RocksFalling, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Game/RocksFalling/RocksFalling06.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Game/RocksFalling, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Game/RocksFalling/RocksFalling07.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Rooms/Treasury/DepositGold, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Rooms/Treasury/DepositGold/DepositGold1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Rooms/Treasury/DepositGold, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Rooms/Treasury/DepositGold/DepositGold2.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Rooms/Treasury/DepositGold, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Rooms/Treasury/DepositGold/DepositGold3.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Rooms/Treasury/DepositGold, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Rooms/Treasury/DepositGold/DepositGold4.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Rooms/Treasury/DepositGold, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Rooms/Treasury/DepositGold/DepositGold5.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Spells/Defense, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Spells/Defense/healspell1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Spells/Haste, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Spells/Haste/healspell1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Spells/Heal, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Spells/Heal/healspell1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Spells/Heal, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Spells/Heal/healspell2.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Spells/Heal, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Spells/Heal/healspell3.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Spells/Slow, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Spells/Slow/healspell1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Traps/Cannon/Fire, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Spatial/Traps/Cannon/Fire/cannon_firing.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Interface/Click, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Interface/Click/click.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Interface/PickSelector, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Interface/PickSelector/PickSelector.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/AllyDefeated, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/AllyDefeated/OD_voice_keeper(neutral)_allydefeated1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/AllyDefeated, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/AllyDefeated/OD_voice_keeper(neutral)_allydefeated2.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/AllyDefeated, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/AllyDefeated/OD_voice_keeper(neutral)_allydefeated3.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/AllyDefeated, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/AllyDefeated/OD_voice_keeper(neutral)_allydefeated4.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/CreatureNew, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/CreatureNew/OD_voice_keeper(neutral)_creaturenew1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/CreatureNew, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/CreatureNew/OD_voice_keeper(neutral)_creaturenew2.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/CreatureNew, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/CreatureNew/OD_voice_keeper(neutral)_creaturenew3.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/CreatureNoBed, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/CreatureNoBed/OD_voice_keeper(neutral)_creaturebed1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/CreatureNoBed, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/CreatureNoBed/OD_voice_keeper(neutral)_creaturebed2v1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/CreatureNoBed, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/CreatureNoBed/OD_voice_keeper(neutral)_creaturebed2v2.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/CreatureNoFood, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/CreatureNoFood/OD_voice_keeper(neutral)_creaturehungry1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/CreatureNoFood, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/CreatureNoFood/OD_voice_keeper(neutral)_creaturehungry3.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/Defeat, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/Defeat/OD_voice_keeper(neutral)_defeat1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/Defeat, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/Defeat/OD_voice_keeper(neutral)_defeat3.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/GoalFailed, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/GoalFailed/OD_voice_keeper(neutral)_objectivefailed1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/GoalFailed, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/GoalFailed/OD_voice_keeper(neutral)_objectivefailed2.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/GoalMet, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/GoalMet/OD_voice_keeper(neutral)_objectivemet1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/GoalMet, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/GoalMet/OD_voice_keeper(neutral)_objectivemet2.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/Lost, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/Lost/OD_voice_keeper(neutral)_defeat2.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/Victory, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/Victory/OD_voice_keeper(neutral)_victory1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/Victory, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/Victory/OD_voice_keeper(neutral)_victory2.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/Victory, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/Victory/OD_voice_keeper(neutral)_victory3.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/WeAreUnderAttack, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/WeAreUnderAttack/OD_voice_keeper(neutral)_weareunderattack1v1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/WeAreUnderAttack, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/WeAreUnderAttack/OD_voice_keeper(neutral)_weareunderattack1v2.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/WeAreUnderAttack, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/WeAreUnderAttack/OD_voice_keeper(neutral)_weareunderattack2.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=Default/Keeper/WeAreUnderAttack, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/Default/Keeper/WeAreUnderAttack/OD_voice_keeper(neutral)_weareunderattack3.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=KeeperGroan/Keeper/Lost, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/KeeperGroan/Keeper/Lost/OD_voice_keeper(groan)_defeat1.ogg
(21:33:54) (SoundEffectsManager) [NORMAL] Sound loaded family=KeeperGroan/Keeper/Lost, filename=/nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/share/games/opendungeons/sounds/Relative/KeeperGroan/Keeper/Lost/OD_voice_keeper(groan)_defeat2.ogg
(21:33:54) (Gui) [NORMAL] *** Initializing CEGUI ***
(21:33:54) (Gui) [NORMAL] OgreRenderer created
(21:33:54) (Gui) [NORMAL] OgreResourceProvider created
(21:33:54) (Gui) [NORMAL] OgreImageCodec created
(21:33:54) (StackTraceUnix) [CRITICAL] (StackTraceUnix.cpp:197) signal 11 (Segmentation fault), address is 0x20 from 0x7f3371d821d3
(21:33:54) (StackTraceUnix) [CRITICAL] (StackTraceUnix.cpp:197) [bt]: (1) /nix/store/60bc1q1adf5zizhfw1wlk9w035q1j8vz-ogre-1.10.11/lib/libOgreMain.so.1.10.11 : +0x21c1d3 [0x7f3371d821d3]
(21:33:54) (StackTraceUnix) [CRITICAL] (StackTraceUnix.cpp:197) [bt]: (2) /nix/store/60bc1q1adf5zizhfw1wlk9w035q1j8vz-ogre-1.10.11/lib/libOgreMain.so.1.10.11 : +0x21c1d3 [0x7f3371d821d3]
(21:33:54) (StackTraceUnix) [CRITICAL] (StackTraceUnix.cpp:197) [bt]: (3) /nix/store/60bc1q1adf5zizhfw1wlk9w035q1j8vz-ogre-1.10.11/lib/libOgreMain.so.1.10.11 : Ogre::VertexBufferBinding::setBinding(unsigned short, Ogre::SharedPtr<Ogre::HardwareVertexBuffer> const&)+0x10b [0x7f3371d817eb]
(21:33:54) (StackTraceUnix) [CRITICAL] (StackTraceUnix.cpp:197) [bt]: (4) /nix/store/kwwcqhjy6vi39diqm836fpi51ms2vagv-cegui-0.8.7/lib/libCEGUIOgreRenderer-0.so.2 : +0x15854 [0x7f3373304854]
(21:33:54) (StackTraceUnix) [CRITICAL] (StackTraceUnix.cpp:197) [bt]: (5) /nix/store/kwwcqhjy6vi39diqm836fpi51ms2vagv-cegui-0.8.7/lib/libCEGUIOgreRenderer-0.so.2 : CEGUI::OgreGeometryBuffer::OgreGeometryBuffer(CEGUI::OgreRenderer&, Ogre::RenderSystem&)+0x13e [0x7f3373305a3e]
(21:33:54) (StackTraceUnix) [CRITICAL] (StackTraceUnix.cpp:197) [bt]: (6) /nix/store/kwwcqhjy6vi39diqm836fpi51ms2vagv-cegui-0.8.7/lib/libCEGUIOgreRenderer-0.so.2 : CEGUI::OgreRenderer::createGeometryBuffer()+0x3e [0x7f337330c34e]
(21:33:54) (StackTraceUnix) [CRITICAL] (StackTraceUnix.cpp:197) [bt]: (7) /nix/store/kwwcqhjy6vi39diqm836fpi51ms2vagv-cegui-0.8.7/lib/libCEGUIBase-0.so.2 : CEGUI::MouseCursor::MouseCursor()+0x51 [0x7f33735300c1]
(21:33:54) (StackTraceUnix) [CRITICAL] (StackTraceUnix.cpp:197) [bt]: (8) /nix/store/kwwcqhjy6vi39diqm836fpi51ms2vagv-cegui-0.8.7/lib/libCEGUIBase-0.so.2 : CEGUI::GUIContext::GUIContext(CEGUI::RenderTarget&)+0x66 [0x7f3373522cd6]
(21:33:54) (StackTraceUnix) [CRITICAL] (StackTraceUnix.cpp:197) [bt]: (9) /nix/store/kwwcqhjy6vi39diqm836fpi51ms2vagv-cegui-0.8.7/lib/libCEGUIBase-0.so.2 : CEGUI::System::createGUIContext(CEGUI::RenderTarget&)+0x36 [0x7f3373557496]
(21:33:54) (StackTraceUnix) [CRITICAL] (StackTraceUnix.cpp:197) [bt]: (10) /nix/store/kwwcqhjy6vi39diqm836fpi51ms2vagv-cegui-0.8.7/lib/libCEGUIBase-0.so.2 : CEGUI::System::System(CEGUI::Renderer&, CEGUI::ResourceProvider*, CEGUI::XMLParser*, CEGUI::ImageCodec*, CEGUI::ScriptModule*, CEGUI::String const&, CEGUI::String const&)+0x371 [0x7f3373557941]
(21:33:54) (StackTraceUnix) [CRITICAL] (StackTraceUnix.cpp:197) [bt]: (11) /nix/store/kwwcqhjy6vi39diqm836fpi51ms2vagv-cegui-0.8.7/lib/libCEGUIBase-0.so.2 : CEGUI::System::create(CEGUI::Renderer&, CEGUI::ResourceProvider*, CEGUI::XMLParser*, CEGUI::ImageCodec*, CEGUI::ScriptModule*, CEGUI::String const&, CEGUI::String const&, int)+0x3df [0x7f33735585ef]
(21:33:54) (StackTraceUnix) [CRITICAL] (StackTraceUnix.cpp:197) [bt]: (12) /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/bin/opendungeons : Gui::Gui(SoundEffectsManager*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x6f0 [0x65ca50]
(21:33:54) (StackTraceUnix) [CRITICAL] (StackTraceUnix.cpp:197) [bt]: (13) /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/bin/opendungeons : ODApplication::startClient()+0x451 [0x720e31]
(21:33:54) (StackTraceUnix) [CRITICAL] (StackTraceUnix.cpp:197) [bt]: (14) /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/bin/opendungeons : ODApplication::startGame(boost::program_options::variables_map&)+0x32d [0x72197d]
(21:33:54) (StackTraceUnix) [CRITICAL] (StackTraceUnix.cpp:197) [bt]: (15) /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/bin/opendungeons : main+0x36d [0x4f48dd]
(21:33:54) (StackTraceUnix) [CRITICAL] (StackTraceUnix.cpp:197) [bt]: (16) /nix/store/a6rnjp15qgp8a699dlffqj94hzy1nldg-glibc-2.32/lib/libc.so.6 : __libc_start_main+0xed [0x7f3372ba4dbd]
(21:33:54) (StackTraceUnix) [CRITICAL] (StackTraceUnix.cpp:197) [bt]: (17) /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/bin/opendungeons : _start+0x2a [0x4f4a1a]
signal 11 (Segmentation fault), address is 0x20 from 0x7f3371d821d3
[bt]: (1) /nix/store/60bc1q1adf5zizhfw1wlk9w035q1j8vz-ogre-1.10.11/lib/libOgreMain.so.1.10.11 : +0x21c1d3 [0x7f3371d821d3]
[bt]: (2) /nix/store/60bc1q1adf5zizhfw1wlk9w035q1j8vz-ogre-1.10.11/lib/libOgreMain.so.1.10.11 : +0x21c1d3 [0x7f3371d821d3]
[bt]: (3) /nix/store/60bc1q1adf5zizhfw1wlk9w035q1j8vz-ogre-1.10.11/lib/libOgreMain.so.1.10.11 : Ogre::VertexBufferBinding::setBinding(unsigned short, Ogre::SharedPtr<Ogre::HardwareVertexBuffer> const&)+0x10b [0x7f3371d817eb]
[bt]: (4) /nix/store/kwwcqhjy6vi39diqm836fpi51ms2vagv-cegui-0.8.7/lib/libCEGUIOgreRenderer-0.so.2 : +0x15854 [0x7f3373304854]
[bt]: (5) /nix/store/kwwcqhjy6vi39diqm836fpi51ms2vagv-cegui-0.8.7/lib/libCEGUIOgreRenderer-0.so.2 : CEGUI::OgreGeometryBuffer::OgreGeometryBuffer(CEGUI::OgreRenderer&, Ogre::RenderSystem&)+0x13e [0x7f3373305a3e]
[bt]: (6) /nix/store/kwwcqhjy6vi39diqm836fpi51ms2vagv-cegui-0.8.7/lib/libCEGUIOgreRenderer-0.so.2 : CEGUI::OgreRenderer::createGeometryBuffer()+0x3e [0x7f337330c34e]
[bt]: (7) /nix/store/kwwcqhjy6vi39diqm836fpi51ms2vagv-cegui-0.8.7/lib/libCEGUIBase-0.so.2 : CEGUI::MouseCursor::MouseCursor()+0x51 [0x7f33735300c1]
[bt]: (8) /nix/store/kwwcqhjy6vi39diqm836fpi51ms2vagv-cegui-0.8.7/lib/libCEGUIBase-0.so.2 : CEGUI::GUIContext::GUIContext(CEGUI::RenderTarget&)+0x66 [0x7f3373522cd6]
[bt]: (9) /nix/store/kwwcqhjy6vi39diqm836fpi51ms2vagv-cegui-0.8.7/lib/libCEGUIBase-0.so.2 : CEGUI::System::createGUIContext(CEGUI::RenderTarget&)+0x36 [0x7f3373557496]
[bt]: (10) /nix/store/kwwcqhjy6vi39diqm836fpi51ms2vagv-cegui-0.8.7/lib/libCEGUIBase-0.so.2 : CEGUI::System::System(CEGUI::Renderer&, CEGUI::ResourceProvider*, CEGUI::XMLParser*, CEGUI::ImageCodec*, CEGUI::ScriptModule*, CEGUI::String const&, CEGUI::String const&)+0x371 [0x7f3373557941]
[bt]: (11) /nix/store/kwwcqhjy6vi39diqm836fpi51ms2vagv-cegui-0.8.7/lib/libCEGUIBase-0.so.2 : CEGUI::System::create(CEGUI::Renderer&, CEGUI::ResourceProvider*, CEGUI::XMLParser*, CEGUI::ImageCodec*, CEGUI::ScriptModule*, CEGUI::String const&, CEGUI::String const&, int)+0x3df [0x7f33735585ef]
[bt]: (12) /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/bin/opendungeons : Gui::Gui(SoundEffectsManager*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x6f0 [0x65ca50]
[bt]: (13) /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/bin/opendungeons : ODApplication::startClient()+0x451 [0x720e31]
[bt]: (14) /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/bin/opendungeons : ODApplication::startGame(boost::program_options::variables_map&)+0x32d [0x72197d]
[bt]: (15) /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/bin/opendungeons : main+0x36d [0x4f48dd]
[bt]: (16) /nix/store/a6rnjp15qgp8a699dlffqj94hzy1nldg-glibc-2.32/lib/libc.so.6 : __libc_start_main+0xed [0x7f3372ba4dbd]
[bt]: (17) /nix/store/mgvppfh874gx51kwah1mcrfg42p4p8p0-opendungeons-0.7.1/bin/opendungeons : _start+0x2a [0x4f4a1a]
double free or corruption (out)
zsh: abort (core dumped) 
```
